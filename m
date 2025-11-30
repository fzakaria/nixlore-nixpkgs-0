From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.levenshtein: 0.27.1 -> 0.27.3
Date: Sun, 30 Nov 2025 06:02:23 +0000
Message-ID: <466481.c3592260876@nixpkgs.nixlore.dev>
In-Reply-To: <466481@nixpkgs.nixlore.dev>
References: <466481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466481#issuecomment-3592260876
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466481`
Commit: `b4ecb446df366f9e7c3a5ff9777700bf3da266e8`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- nitrokey-fido2-firmware
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 107 packages built:

- anime-downloader
- anime-downloader.dist
- apostrophe
- atomic-operator
- atomic-operator.dist
- carburetor
- changedetection-io
- changedetection-io.dist
- creds
- creds.dist
- eyewitness
- frigate
- gnome-pass-search-provider
- ibus-engines.uniemoji
- knowsmore
- knowsmore.dist
- mokuro
- mokuro.dist
- mov-cli
- mov-cli.dist
- osc-cli
- osc-cli.dist
- owocr
- owocr.dist
- puddletag
- puddletag.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python312Packages.attacut
- python312Packages.attacut.dist
- python312Packages.autofaiss
- python312Packages.autofaiss.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.epitran
- python312Packages.epitran.dist
- python312Packages.fire
- python312Packages.fire.dist
- python312Packages.fuzzywuzzy
- python312Packages.fuzzywuzzy.dist
- python312Packages.levenshtein
- python312Packages.levenshtein.dist
- python312Packages.llama-stack-client
- python312Packages.llama-stack-client.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.nkdfu
- python312Packages.nkdfu.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.panphon
- python312Packages.panphon.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pynitrokey
- python312Packages.pynitrokey.dist
- python312Packages.ssg
- python312Packages.ssg.dist
- python312Packages.thefuzz
- python312Packages.thefuzz.dist
- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python312Packages.trytond
- python312Packages.trytond.dist
- python312Packages.videocr
- python312Packages.videocr.dist
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.autofaiss
- python313Packages.autofaiss.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.epitran
- python313Packages.epitran.dist
- python313Packages.fire
- python313Packages.fire.dist
- python313Packages.fuzzywuzzy
- python313Packages.fuzzywuzzy.dist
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
- python313Packages.panphon
- python313Packages.panphon.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.ssg
- python313Packages.ssg.dist
- python313Packages.thefuzz
- python313Packages.thefuzz.dist
- trytond (python313Packages.trytond)
- trytond.dist (python313Packages.trytond.dist)
- python313Packages.videocr
- python313Packages.videocr.dist
- streamcontroller
- tractor
- tractor.dist
- ulauncher
- ulauncher.dist

---

Error logs: `x86_64-linux`

nitrokey-fido2-firmware
<pre>src/memory_layout.h:16:2: warning: #warning Setting pages to 128 [-Wcpp]
writer.c:(.text._write_r+0x10): warning: _write is not implemented and will always fail

grep -F &#x27;#warning&#x27; build-*.log | grep -v &quot;warning:&quot; | sort -u
   13 | #warning &quot;Using production bootloader key&quot;
   16 | #warning Setting pages to 128
   22 | #warning &quot;Selecting prod bootloader key for pages==128&quot;
   48 |           #warning &quot;ROP==2 enabled&quot;

mkdir -p release/
rm release/*
rm: cannot remove &#x27;release/*&#x27;: No such file or directory
make: [Makefile:95: release-buildv] Error 1 (ignored)
nitropy fido2 util mergehex --attestation-key &quot;8611a1acd28d9dd41fbb5047c030818d5d4d7328baf87bf8141f70d396f2ae14&quot; --attestation-cert &quot;../../keys/attestation/device_cert.der&quot; --lock --pages 128 solo.hex bootloader.hex all.hex
Command line tool to interact with Nitrokey devices 0.11.2
Usage: nitropy fido2 util [OPTIONS] COMMAND [ARGS]...
Try &#x27;nitropy fido2 util -h&#x27; for help.

Error: No such command &#x27;mergehex&#x27;.
make: *** [Makefile:96: release-buildv] Error 2</pre>
