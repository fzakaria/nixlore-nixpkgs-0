From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf, python3Packages.pymupdf: update to 1.28.x
Date: Mon, 12 Oct 2026 20:52:32 +0000
Message-ID: <573327.c6132412466@nixpkgs.nixlore.dev>
In-Reply-To: <573327@nixpkgs.nixlore.dev>
References: <573327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573327#issuecomment-6132412466
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573327 --checkout commit`
Commit: `668d5c636a69651e8f67bba6172c634f793666b4`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 36 packages failed to build:

- cardimpose
- censor
- fancy-cat
- browsr
- librum
- lue
- mcomix
- libretranslate
- pdf-mcp
- pdfalyzer
- plakativ
- python313Packages.argos-translate-files
- python313Packages.cardimpose
- python313Packages.libretranslate
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.llm-pdf-to-images
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- python313Packages.pytikz-allefeld
- python314Packages.argos-translate-files
- python314Packages.cardimpose
- python314Packages.libretranslate
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python313Packages.pdf2docx
- python314Packages.llm-pdf-to-images
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytikz-allefeld
- termpdfpy
- python314Packages.svgdigitizer
- tests.texlive.binaries
- python313Packages.svgdigitizer
- typ2docx

  ✅ 47 packages built:

- beamerpresenter (beamerpresenter-mupdf)
- advi
- auto-multiple-choice
- gcs
- doujinshi-dl
- img2pdf
- libcupsfilters
- git-sim
- llpp
- manga-cli
- manim
- manim-slides
- mmixware
- mupdf
- mupdf-headless
- ne
- nuweb
- ocrmypdf
- pdf-cli
- pdfarranger
- perlPackages.NetCUPS (perl5Packages.NetCUPS)
- python313Packages.img2pdf
- bluespec
- python313Packages.manim
- python313Packages.ocrmypdf
- paperless-ngx
- haskellPackages.reanimate
- python314Packages.img2pdf
- python314Packages.manim
- python314Packages.ocrmypdf
- python314Packages.manimgl
- sioyek
- python313Packages.manimgl
- tests.texlive.allLanguages.luatex
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveMedium
- texpresso
- yosys-bluespec
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- texliveFullWithDocs

---

fancy-cat
<pre>ld: warning: option -s is obsolete and being ignored
install -d ./local/bin
install -m 755  build/release/mutool build/release/mupdf-gl ./local/bin
make: Leaving directory &#x27;/nix/var/nix/builds/nix-61795-1203375304/source/deps/mupdf&#x27;
/nix/store/jzmhc903lv28d181csi4qsysvdl130kg-zig-0.15.2/bin/zig build-exe -fllvm --dep config.zig --dep build_config --dep types.zig -Mroot=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/build/tables.zig --dep types.zig -Mconfig.zig=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/config.zig --dep types.zig --dep config.zig --dep types.x.zig --dep config.x.zig -Mbuild_config=.zig-cache/o/fd18b32249ff398bc4015853405e77cf/build_config2.zig --dep config.zig -Mtypes.zig=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/types.zig --dep config.x.zig -Mtypes.x.zig=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/x/types.x.zig --dep types.x.zig --dep types.zig --dep config.zig -Mconfig.x.zig=/nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/x/config.x.zig --cache-dir .zig-cache --global-cache-dir /nix/var/nix/builds/nix-61795-1203375304/tmp.jLe31QJ0XK --name uucode_build_tables --zig-lib-dir /nix/store/jzmhc903lv28d181csi4qsysvdl130kg-zig-0.15.2/lib/zig/ --listen=-
cd /nix/store/h03mq3rhkw9spd8la3zs95xnzvlxq7z2-zig-packages/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM &amp;&amp; ./../../../var/nix/builds/nix-61795-1203375304/source/.zig-cache/o/0ed8e1e78e052c2302f068b70fe171c2/uucode_build_tables /nix/var/nix/builds/nix-61795-1203375304/source/.zig-cache/o/6f9efccff641026d2b7715f5a29dbe32/tables.zig
install
+- install fancy-cat
   +- compile exe fancy-cat Debug native
      +- run exe uucode_build_tables (tables.zig) failure
error: failed to spawn and capture stdio from ./../../../var/nix/builds/nix-61795-1203375304/source/.zig-cache/o/0ed8e1e78e052c2302f068b70fe171c2/uucode_build_tables: FileNotFound

Build Summary: 3/7 steps succeeded; 1 failed
install transitive failure
+- install fancy-cat transitive failure
   +- compile exe fancy-cat Debug native transitive failure
      +- run exe uucode_build_tables (tables.zig) failure

error: the following build command failed with exit code 1:
.zig-cache/o/32a5e5b60e7f3d6b7a1190c52c93adcf/build /nix/store/jzmhc903lv28d181csi4qsysvdl130kg-zig-0.15.2/bin/zig /nix/store/jzmhc903lv28d181csi4qsysvdl130kg-zig-0.15.2/lib/zig /nix/var/nix/builds/nix-61795-1203375304/source .zig-cache /nix/var/nix/builds/nix-61795-1203375304/tmp.jLe31QJ0XK --seed 0xc6d710dc -Zf3f0a6c0a7db38d4 -j10 --system --verbose</pre>

tests.texlive.binaries
<pre>failed &#x27;latexminted --version&#x27; (exit code: 1)
  &gt; Traceback (most recent call last):
  &gt;   File &quot;/nix/store/c4cyav140a53hvsmyhyf7wif5ary9kln-texlive-binaries/bin/latexminted&quot;, line 373, in &lt;module&gt;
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
