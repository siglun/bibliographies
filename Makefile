
TEXTS := language-function.text references.text metaphysics.text \
	misc-biology.text continental.text

default: bibliography.i

INDXBIB := $(if $(wildcard /usr/local/bin/indxbib), \
	/usr/local/bin/indxbib,indxbib)

bibliography.i: bibliography.list $(TEXTS)
	$(INDXBIB) -f $< -o bibliography

# cat `cat bibliography.list` > bibliography

bibliography.list: $(TEXTS)
	printf '%s\n' $^ > $@

.PHONY: default

