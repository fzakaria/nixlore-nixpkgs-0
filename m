From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymupdf: 1.26.4 -> 1.26.5
Date: Thu, 23 Oct 2025 20:04:18 +0000
Message-ID: <454901.c3438917836@nixpkgs.nixlore.dev>
In-Reply-To: <454901@nixpkgs.nixlore.dev>
References: <454901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454901#issuecomment-3438917836
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454901`
Commit: [`2855c2001f24a9a557bf49d914ef5464014505f6`](https://github.com/NixOS/nixpkgs/commit/2855c2001f24a9a557bf49d914ef5464014505f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2855c2001f24a9a557bf49d914ef5464014505f6..pull/454901/head))
Merge: [`407de2e5b1f22999f0ff84fda70f4d128feb83da`](https://github.com/NixOS/nixpkgs/commit/407de2e5b1f22999f0ff84fda70f4d128feb83da)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18758904370

---
### `x86_64-linux`

  :x: 63 packages failed to build:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- mcomix
- mcomix.dist
- newelle
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `x86_64-linux`

python312Packages.pymupdf
<pre>  File &quot;/build/source/pipcl.py&quot;, line 2816, in run_if
    run( command, caller=caller+1)
  File &quot;/build/source/pipcl.py&quot;, line 2385, in run
    cp = subprocess.run(
         ^^^^^^^^^^^^^^^
  File &quot;/nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG \
    -MD -MF /build/source/src/build/_extra.so.d \
    -o /build/source/src/build/_extra.so \
     /build/source/src/build/extra.i.cpp.o \
    -L/nix/store/5m2mqcyzih24s6ss62iq4m2layhscgb9-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -L/nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/lib  -ldl -L/nix/store/rzcr0x771wci7h5yqbmd2zvb8fkik3da-libxcrypt-4.4.38/lib -lm \
    -Wl,-rpath,&#x27;$ORIGIN&#x27;,-z,origin \
    -DPy_LIMITED_API=0x030c0000&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.pymupdf
<pre>    cp = subprocess.run(
            command2,
    ...&lt;6 lines&gt;...
            timeout=timeout,
            )
  File &quot;/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG \
    -MD -MF /build/source/src/build/_extra.cpython-313-x86_64-linux-gnu.so.d \
    -o /build/source/src/build/_extra.cpython-313-x86_64-linux-gnu.so \
     /build/source/src/build/extra.i.cpp.o \
    -L/nix/store/88z1p2ibpi96hl9njr9x1vhqmrib6x8s-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib  -ldl  -lm \
    -Wl,-rpath,&#x27;$ORIGIN&#x27;,-z,origin&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 59 packages failed to build:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- mcomix
- mcomix.dist
- newelle
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `aarch64-linux`

python312Packages.pymupdf
<pre>  File &quot;/build/source/pipcl.py&quot;, line 2816, in run_if
    run( command, caller=caller+1)
  File &quot;/build/source/pipcl.py&quot;, line 2385, in run
    cp = subprocess.run(
         ^^^^^^^^^^^^^^^
  File &quot;/nix/store/01b2c1sr1f59iccr966p1y9672qrq32x-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG \
    -MD -MF /build/source/src/build/_extra.so.d \
    -o /build/source/src/build/_extra.so \
     /build/source/src/build/extra.i.cpp.o \
    -L/nix/store/2p267f42h37a9d1n9xr2mwas14fpx8m3-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -L/nix/store/01b2c1sr1f59iccr966p1y9672qrq32x-python3-3.12.11/lib  -ldl -L/nix/store/3vx4bz3x26xl2j2c7lxq8v5hlx02v5ix-libxcrypt-4.4.38/lib -lm \
    -Wl,-rpath,&#x27;$ORIGIN&#x27;,-z,origin \
    -DPy_LIMITED_API=0x030c0000&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.pymupdf
<pre>    cp = subprocess.run(
            command2,
    ...&lt;6 lines&gt;...
            timeout=timeout,
            )
  File &quot;/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG \
    -MD -MF /build/source/src/build/_extra.cpython-313-aarch64-linux-gnu.so.d \
    -o /build/source/src/build/_extra.cpython-313-aarch64-linux-gnu.so \
     /build/source/src/build/extra.i.cpp.o \
    -L/nix/store/dadwg78y86f42hyj2i9n5qflzp2xa421-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -L/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/lib  -ldl  -lm \
    -Wl,-rpath,&#x27;$ORIGIN&#x27;,-z,origin&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 60 packages failed to build:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- mcomix
- mcomix.dist
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `x86_64-darwin`

python312Packages.pymupdf
<pre>  File &quot;/nix/build/nix-7142-3642876786/source/pipcl.py&quot;, line 2816, in run_if
    run( command, caller=caller+1)
  File &quot;/nix/build/nix-7142-3642876786/source/pipcl.py&quot;, line 2385, in run
    cp = subprocess.run(
         ^^^^^^^^^^^^^^^
  File &quot;/nix/store/fnada02q7c39gk1xjxz6kza4ayzaq0p1-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG -undefined dynamic_lookup \
    -MD -MF /nix/build/nix-7142-3642876786/source/src/build/_extra.so.d \
    -o /nix/build/nix-7142-3642876786/source/src/build/_extra.so \
     /nix/build/nix-7142-3642876786/source/src/build/extra.i.cpp.o \
    -L/nix/store/wlq4ckg00ki9n40kf82pbkkszp7fqggk-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -ldl -L/nix/store/drynnhb8cnlfjcx9wwj7jadszxagkzqm-libxcrypt-4.4.38/lib -framework CoreFoundation \
    -Wl,-rpath,@loader_path/ \
    -DPy_LIMITED_API=0x030c0000&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.pymupdf
<pre>    cp = subprocess.run(
            command2,
    ...&lt;6 lines&gt;...
            timeout=timeout,
            )
  File &quot;/nix/store/ddvx7n1y63g4i9bg0bim3r4ick1cc8x9-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG -undefined dynamic_lookup \
    -MD -MF /nix/build/nix-7142-3642876787/source/src/build/_extra.cpython-313-darwin.so.d \
    -o /nix/build/nix-7142-3642876787/source/src/build/_extra.cpython-313-darwin.so \
     /nix/build/nix-7142-3642876787/source/src/build/extra.i.cpp.o \
    -L/nix/store/9k6svbjm642xpwp7qaa0kaf00f96c7sq-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -ldl -framework CoreFoundation \
    -Wl,-rpath,@loader_path/&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 60 packages failed to build:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- mcomix
- mcomix.dist
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `aarch64-darwin`

python312Packages.pymupdf
<pre>  File &quot;/nix/build/nix-8081-690911760/source/pipcl.py&quot;, line 2816, in run_if
    run( command, caller=caller+1)
  File &quot;/nix/build/nix-8081-690911760/source/pipcl.py&quot;, line 2385, in run
    cp = subprocess.run(
         ^^^^^^^^^^^^^^^
  File &quot;/nix/store/amnm5l9wmqkzk2paibhy81vp690dhrdk-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG -undefined dynamic_lookup \
    -MD -MF /nix/build/nix-8081-690911760/source/src/build/_extra.so.d \
    -o /nix/build/nix-8081-690911760/source/src/build/_extra.so \
     /nix/build/nix-8081-690911760/source/src/build/extra.i.cpp.o \
    -L/nix/store/s0lqffs22kp61mf3wzg3s7za0a5byx20-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -ldl -L/nix/store/g80r1zpbqg5shrsnwjr8svsgzqpyyg19-libxcrypt-4.4.38/lib -framework CoreFoundation \
    -Wl,-rpath,@loader_path/ \
    -DPy_LIMITED_API=0x030c0000&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.pymupdf
<pre>    cp = subprocess.run(
            command2,
    ...&lt;6 lines&gt;...
            timeout=timeout,
            )
  File &quot;/nix/store/s7ik6dazn4nd2jdg9l36qf5q0z18sjyk-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG -undefined dynamic_lookup \
    -MD -MF /nix/build/nix-8081-690911759/source/src/build/_extra.cpython-313-darwin.so.d \
    -o /nix/build/nix-8081-690911759/source/src/build/_extra.cpython-313-darwin.so \
     /nix/build/nix-8081-690911759/source/src/build/extra.i.cpp.o \
    -L/nix/store/4y7482rrpzmfj30hp3vg6jmpvj9qnqil-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -ldl -framework CoreFoundation \
    -Wl,-rpath,@loader_path/&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
