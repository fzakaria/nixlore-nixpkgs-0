From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidfuzz: fix atomic failures on darwin
Date: Fri, 13 Feb 2026 22:03:02 +0000
Message-ID: <490176.c3899762760@nixpkgs.nixlore.dev>
In-Reply-To: <490176@nixpkgs.nixlore.dev>
References: <490176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490176#issuecomment-3899762760
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490176`
Commit: `5de985dceac38b712c84885577f89068a78679d0`

---
### `aarch64-darwin`

  :x: 9 packages failed to build:

- nitrokey-fido2-firmware
- python313Packages.epitran
- python313Packages.epitran.dist
- python313Packages.panphon
- python313Packages.panphon.dist
- python314Packages.epitran
- python314Packages.epitran.dist
- python314Packages.panphon
- python314Packages.panphon.dist

  :white_check_mark: 147 packages built:

- calibre-web
- calibre-web.dist
- changedetection-io
- changedetection-io.dist
- creds
- creds.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- instawow
- instawow.dist
- mealie
- mealie.dist
- mokuro
- mokuro.dist
- mov-cli
- mov-cli.dist
- osc-cli
- osc-cli.dist
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.autofaiss
- python313Packages.autofaiss.dist
- python313Packages.avwx-engine
- python313Packages.avwx-engine.dist
- python313Packages.cleo
- python313Packages.cleo.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.fire
- python313Packages.fire.dist
- python313Packages.fuzzywuzzy
- python313Packages.fuzzywuzzy.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.jarowinkler
- python313Packages.jarowinkler.dist
- python313Packages.jiwer
- python313Packages.jiwer.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.levenshtein
- python313Packages.levenshtein.dist
- python313Packages.llama-stack-client
- python313Packages.llama-stack-client.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.nkdfu
- python313Packages.nkdfu.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.rapidfuzz
- python313Packages.rapidfuzz.dist
- python313Packages.rigour
- python313Packages.rigour.dist
- python313Packages.ssg
- python313Packages.ssg.dist
- python313Packages.syncedlyrics
- python313Packages.syncedlyrics.dist
- python313Packages.thefuzz
- python313Packages.thefuzz.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.unstructured
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.unstructured.dist
- python313Packages.videocr
- python313Packages.videocr.dist
- python314Packages.attacut
- python314Packages.attacut.dist
- python314Packages.autofaiss
- python314Packages.autofaiss.dist
- python314Packages.avwx-engine
- python314Packages.avwx-engine.dist
- python314Packages.cleo
- python314Packages.cleo.dist
- python314Packages.comicapi
- python314Packages.comicapi.dist
- python314Packages.fire
- python314Packages.fire.dist
- python314Packages.fuzzywuzzy
- python314Packages.fuzzywuzzy.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.jarowinkler
- python314Packages.jarowinkler.dist
- python314Packages.jiwer
- python314Packages.jiwer.dist
- python314Packages.levenshtein
- python314Packages.levenshtein.dist
- python314Packages.llama-stack-client
- python314Packages.llama-stack-client.dist
- python314Packages.manga-ocr
- python314Packages.manga-ocr.dist
- python314Packages.nkdfu
- python314Packages.nkdfu.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist
- python314Packages.rapidfuzz
- python314Packages.rapidfuzz.dist
- python314Packages.rigour
- python314Packages.rigour.dist
- python314Packages.ssg
- python314Packages.ssg.dist
- python314Packages.syncedlyrics
- python314Packages.syncedlyrics.dist
- python314Packages.thefuzz
- python314Packages.thefuzz.dist
- python314Packages.unstructured
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.unstructured.dist
- python314Packages.videocr
- python314Packages.videocr.dist
- spotdl
- spotdl.dist
- streamrip
- streamrip.dist
- tts
- tts.dist
- typ2docx
- typ2docx.dist
- unstructured-api

---

Error logs: `aarch64-darwin`

nitrokey-fido2-firmware
<pre>*** src/rng.c
src/main.c: In function &#x27;main&#x27;:
src/main.c:55:5: error: too many arguments to function &#x27;device_init&#x27;; expected 0, have 2
   55 |     device_init(argc, argv);
      |     ^~~~~~~~~~~ ~~~~
In file included from src/app.h:11,
                 from ../../fido2/log.h:11,
                 from src/main.c:18:
src/solo.h:4:6: note: declared here
    4 | void device_init();
      |      ^~~~~~~~~~~
make[1]: *** [build/application.mk:67: src/main.o] Error 1
make[1]: *** Waiting for unfinished jobs....
src/flash.c: In function &#x27;flash_option_bytes_init&#x27;:
src/flash.c:48:12: warning: #warning &quot;ROP==2 enabled&quot; [-Wcpp]
   48 |           #warning &quot;ROP==2 enabled&quot;
      |            ^~~~~~~
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-76133-129052127/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>

python313Packages.panphon
<pre>    ~~~~~~~~~^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known

======================================================================
ERROR: test_find_unused_port (test.test_support.TestSupport.test_find_unused_port)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/test/test_support.py&quot;, line 161, in test_find_unused_port
    port = socket_helper.find_unused_port()
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/test/support/socket_helper.py&quot;, line 77, in find_unused_port
    port = bind_port(tempsock)
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/test/support/socket_helper.py&quot;, line 116, in bind_port
    sock.bind((host, 0))
    ~~~~~~~~~^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known

----------------------------------------------------------------------
Ran 50 tests in 2.520s

FAILED (errors=3, skipped=2)</pre>

python314Packages.panphon
<pre>    ~~~~~~~~~^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known

======================================================================
ERROR: test_find_unused_port (test.test_support.TestSupport.test_find_unused_port)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/test/test_support.py&quot;, line 161, in test_find_unused_port
    port = socket_helper.find_unused_port()
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/test/support/socket_helper.py&quot;, line 77, in find_unused_port
    port = bind_port(tempsock)
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/test/support/socket_helper.py&quot;, line 116, in bind_port
    sock.bind((host, 0))
    ~~~~~~~~~^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known

----------------------------------------------------------------------
Ran 51 tests in 2.057s

FAILED (errors=3, skipped=2)</pre>
