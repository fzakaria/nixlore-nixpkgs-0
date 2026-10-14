From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf, python3Packages.pymupdf: update to 1.28.x
Date: Wed, 14 Oct 2026 19:57:24 +0000
Message-ID: <573327.c6177111358@nixpkgs.nixlore.dev>
In-Reply-To: <573327@nixpkgs.nixlore.dev>
References: <573327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573327#issuecomment-6177111358
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573327 --checkout commit`
Commit: `e02a7fab6754b2637beab910433063e97a3c7c63`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 2 packages failed to build:

- fancy-cat
- tests.texlive.binaries

  ✅ 81 packages built:

- beamerpresenter (beamerpresenter-mupdf)
- advi
- cardimpose
- auto-multiple-choice
- censor
- gcs
- doujinshi-dl
- browsr
- img2pdf
- libcupsfilters
- git-sim
- librum
- llpp
- lue
- manga-cli
- manim
- manim-slides
- mcomix
- mmixware
- mupdf
- mupdf-headless
- ne
- nuweb
- ocrmypdf
- libretranslate
- pdf-cli
- pdf-mcp
- pdfalyzer
- pdfarranger
- perlPackages.NetCUPS (perl5Packages.NetCUPS)
- plakativ
- python313Packages.argos-translate-files
- python313Packages.cardimpose
- python313Packages.img2pdf
- python313Packages.libretranslate
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.llm-pdf-to-images
- bluespec
- python313Packages.manim
- python313Packages.ocrmypdf
- paperless-ngx
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- haskellPackages.reanimate
- python313Packages.pytikz-allefeld
- python314Packages.argos-translate-files
- python314Packages.cardimpose
- python314Packages.img2pdf
- python314Packages.libretranslate
- python313Packages.pdf2docx
- python314Packages.llama-index-readers-file
- python314Packages.llm-pdf-to-images
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.ocrmypdf
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytikz-allefeld
- python314Packages.svgdigitizer
- sioyek
- termpdfpy
- python313Packages.manimgl
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- python314Packages.llama-index-readers-s3
- texliveMedium
- texpresso
- python313Packages.svgdigitizer
- yosys-bluespec
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf
- typ2docx
- tests.texlive.allLanguages.etex
- texliveFullWithDocs

---

fancy-cat
<pre>ld: warning: option -s is obsolete and being ignored
install -d ./local/bin
install -m 755  build/release/mutool build/release/mupdf-gl ./local/bin
make: Leaving directory &#x27;/nix/var/nix/builds/nix-41756-1094587641/source/deps/mupdf&#x27;
/nix/store/jzmhc903lv28d181csi4qsysvdl130kg-zig-0.15.2/bin/zig build-exe -fllvm --dep config.zig --dep build_config --dep types.zig -Mroot=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/build/tables.zig --dep types.zig -Mconfig.zig=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/config.zig --dep types.zig --dep config.zig --dep types.x.zig --dep config.x.zig -Mbuild_config=.zig-cache/o/fd18b32249ff398bc4015853405e77cf/build_config2.zig --dep config.zig -Mtypes.zig=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/types.zig --dep config.x.zig -Mtypes.x.zig=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/x/types.x.zig --dep types.x.zig --dep types.zig --dep config.zig -Mconfig.x.zig=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/x/config.x.zig --cache-dir .zig-cache --global-cache-dir /nix/var/nix/builds/nix-41756-1094587641/tmp.283Krw5lMC --name uucode_build_tables --zig-lib-dir /nix/store/jzmhc903lv28d181csi4qsysvdl130kg-zig-0.15.2/lib/zig/ --listen=-
cd /nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM &amp;&amp; ./../../../var/nix/builds/nix-41756-1094587641/source/.zig-cache/o/d0f6c9a73251f26988583263ffec0aeb/uucode_build_tables /nix/var/nix/builds/nix-41756-1094587641/source/.zig-cache/o/485bd160134f861961e306aa381f8eb7/tables.zig
install
+- install fancy-cat
   +- compile exe fancy-cat Debug native
      +- run exe uucode_build_tables (tables.zig) failure
error: failed to spawn and capture stdio from ./../../../var/nix/builds/nix-41756-1094587641/source/.zig-cache/o/d0f6c9a73251f26988583263ffec0aeb/uucode_build_tables: FileNotFound

Build Summary: 3/7 steps succeeded; 1 failed
install transitive failure
+- install fancy-cat transitive failure
   +- compile exe fancy-cat Debug native transitive failure
      +- run exe uucode_build_tables (tables.zig) failure

error: the following build command failed with exit code 1:
.zig-cache/o/32a5e5b60e7f3d6b7a1190c52c93adcf/build /nix/store/jzmhc903lv28d181csi4qsysvdl130kg-zig-0.15.2/bin/zig /nix/store/jzmhc903lv28d181csi4qsysvdl130kg-zig-0.15.2/lib/zig /nix/var/nix/builds/nix-41756-1094587641/source .zig-cache /nix/var/nix/builds/nix-41756-1094587641/tmp.283Krw5lMC --seed 0x39664d25 -Z8644aedd2ab6277b -j10 --system --verbose</pre>

tests.texlive.binaries
<pre>failed &#x27;latexminted --version&#x27; (exit code: 1)
  &gt; Traceback (most recent call last):
  &gt;   File &quot;/nix/store/zd18kmmk7fs70r39aq6i2kpr84ci8ybb-texlive-binaries/bin/latexminted&quot;, line 373, in &lt;module&gt;
  &gt;     main()
  &gt;     ~~~~^^
  &gt;   File &quot;/nix/store/1h4g9gk2dywwigh2rdchjm3mpdlzm27q-minted-3.7.0-tex/scripts/minted/latexminted-0.6.0-py3-none-any.whl/latexminted/cmdline.py&quot;, line 148, in main
  &gt;     parser.add_command(&#x27;batch&#x27;, help=&#x27;Batch process highlight, styledef, and clean&#x27;, func=batch)
  &gt;     ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  &gt;   File &quot;/nix/store/1h4g9gk2dywwigh2rdchjm3mpdlzm27q-minted-3.7.0-tex/scripts/minted/latexminted-0.6.0-py3-none-any.whl/latexminted/cmdline.py&quot;, line 41, in add_command
  &gt;     parser = self._command_subparsers.add_parser(name, help=help)
  &gt;   File &quot;/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/argparse.py&quot;, line 1272, in add_parser
  &gt;     parser = self._parser_class(**kwargs)
  &gt; TypeError: ArgParser.__init__() got an unexpected keyword argument &#x27;color&#x27;
tested 463 binaries: 19 ignored, 2 broken, 1 failed</pre>
