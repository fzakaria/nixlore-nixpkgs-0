From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tesseract: 5.5.3 -> 5.5.4
Date: Sun, 08 Nov 2026 00:19:38 +0000
Message-ID: <584234.c6714964029@nixpkgs.nixlore.dev>
In-Reply-To: <584234@nixpkgs.nixlore.dev>
References: <584234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584234#issuecomment-6714964029
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 93fb7600dfc07f15df57e4c6ca27cb4f2f3ea374 → 233b41a0a1a86de501b4d64fd31d9ca39a8d5317
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 93fb7600dfc07f15df57e4c6ca27cb4f2f3ea374 --head cc70a374708c15c58c4e8892e421d2fef28ada7b --patch cc70a374708c15c58c4e8892e421d2fef28ada7b...233b41a0a1a86de501b4d64fd31d9ca39a8d5317
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 5 packages
- `ccextractor`
- `python313Packages.svgdigitizer`
- `python314Packages.svgdigitizer`
- `scantpaper`
- `weblate`

🚫 → 🚫 · 4 packages
- `tdarr-node`
- `tdarr-server`
- `tdarr`
- `weblate.tests.weblate`

✅ → ✅ · 100 packages (93 unique)
- `almanah`
- `apvlv.tests.version`
- `apvlv`
- `arcan-all-wrapped`
- `arcan-wrapped`
- `arcan`
- `babeldoc`
- `browsr`
- `cardimpose` = `python313Packages.cardimpose`
- `cat9-wrapped`
- `censor`
- `cosmic-reader`
- `crow-translate.tests.version`
- `crow-translate`
- `durden-wrapped`
- `evolution-ews`
- `evolutionWithPlugins`
- `evolution`
- `gimagereader-qt`
- `gimagereader`
- `gnome-frog`
- `gradia`
- `gscan2pdf`
- `howdy`
- `invoice2data`
- `kcc`
- `kdePackages.skanpage`
- `kdePackages.spectacle`
- `komikku`
- `libretranslate` = `python313Packages.libretranslate`
- `linux-enable-ir-emitter`
- `liteparse`
- `lue`
- `manga-cli`
- `mcomix.tests.version`
- `mcomix`
- `newelle`
- `ocrmypdf` = `python313Packages.ocrmypdf`
- `ocrodjvu`
- `paperless-ngx.tests.paperless`
- `paperless-ngx`
- `pdfsandwich`
- `perlPackages.ImageOCRTesseract` = `perl5Packages.ImageOCRTesseract`
- `pgsrip`
- `pipeworld-wrapped`
- `plakativ`
- `prio-wrapped`
- `python313Packages.argos-translate-files`
- `python313Packages.layoutparser`
- `python313Packages.llama-index-readers-file`
- `python313Packages.llama-index-readers-s3`
- `python313Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python313Packages.llm-pdf-to-images`
- `python313Packages.ocrmypdf_16`
- `python313Packages.opencv4Full`
- `python313Packages.paddleocr`
- `python313Packages.pdf2docx`
- `python313Packages.pymupdf4llm`
- `python313Packages.pymupdf`
- `python313Packages.pytesseract`
- `python313Packages.pytikz-allefeld`
- `python313Packages.tesserocr`
- `python313Packages.unstructured-inference`
- `python313Packages.videocr`
- `python314Packages.cardimpose`
- `python314Packages.layoutparser`
- `python314Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python314Packages.llm-pdf-to-images`
- `python314Packages.ocrmypdf_16`
- `python314Packages.ocrmypdf`
- `python314Packages.opencv4Full`
- `python314Packages.pdf2docx`
- `python314Packages.pymupdf4llm`
- `python314Packages.pymupdf`
- `python314Packages.pytesseract`
- `python314Packages.pytikz-allefeld`
- `python314Packages.tesserocr`
- `python314Packages.unstructured-inference`
- `python314Packages.videocr`
- `rlama`
- `spamassassin`
- `termpdfpy`
- `tesseract.tests.default` = `tesseract5.tests.default`
- `tesseract` = `tesseract5`
- `textsnatcher`
- `tika.tests.tika`
- `tika`
- `typ2docx`
- `unstructured-api`
- `vimPlugins.openscad-nvim`
- `xarcan`
- `zathuraPkgs.zathura_pdf_mupdf`
- `zathura` = `zathuraPkgs.zathuraWrapper`

### `aarch64-linux`

❌ → ❌ · 5 packages
- `ccextractor`
- `python313Packages.svgdigitizer`
- `python314Packages.svgdigitizer`
- `scantpaper`
- `weblate`

🚫 → 🚫 · 4 packages
- `tdarr-node`
- `tdarr-server`
- `tdarr`
- `weblate.tests.weblate`

✅ → ✅ · 91 packages (84 unique)
- `almanah`
- `apvlv.tests.version`
- `apvlv`
- `arcan-all-wrapped`
- `arcan-wrapped`
- `arcan`
- `browsr`
- `cardimpose` = `python313Packages.cardimpose`
- `cat9-wrapped`
- `censor`
- `cosmic-reader`
- `crow-translate.tests.version`
- `crow-translate`
- `durden-wrapped`
- `evolution-ews`
- `evolutionWithPlugins`
- `evolution`
- `gimagereader-qt`
- `gimagereader`
- `gnome-frog`
- `gradia`
- `gscan2pdf`
- `invoice2data`
- `kcc`
- `kdePackages.skanpage`
- `kdePackages.spectacle`
- `komikku`
- `libretranslate` = `python313Packages.libretranslate`
- `liteparse`
- `lue`
- `manga-cli`
- `mcomix.tests.version`
- `mcomix`
- `newelle`
- `ocrmypdf` = `python313Packages.ocrmypdf`
- `ocrodjvu`
- `paperless-ngx.tests.paperless`
- `paperless-ngx`
- `pdfsandwich`
- `perlPackages.ImageOCRTesseract` = `perl5Packages.ImageOCRTesseract`
- `pgsrip`
- `pipeworld-wrapped`
- `plakativ`
- `prio-wrapped`
- `python313Packages.argos-translate-files`
- `python313Packages.layoutparser`
- `python313Packages.llama-index-readers-file`
- `python313Packages.llama-index-readers-s3`
- `python313Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python313Packages.llm-pdf-to-images`
- `python313Packages.ocrmypdf_16`
- `python313Packages.pdf2docx`
- `python313Packages.pymupdf4llm`
- `python313Packages.pymupdf`
- `python313Packages.pytesseract`
- `python313Packages.pytikz-allefeld`
- `python313Packages.tesserocr`
- `python313Packages.videocr`
- `python314Packages.cardimpose`
- `python314Packages.layoutparser`
- `python314Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python314Packages.llm-pdf-to-images`
- `python314Packages.ocrmypdf_16`
- `python314Packages.ocrmypdf`
- `python314Packages.pdf2docx`
- `python314Packages.pymupdf4llm`
- `python314Packages.pymupdf`
- `python314Packages.pytesseract`
- `python314Packages.pytikz-allefeld`
- `python314Packages.tesserocr`
- `python314Packages.videocr`
- `rlama`
- `spamassassin`
- `termpdfpy`
- `tesseract.tests.default` = `tesseract5.tests.default`
- `tesseract` = `tesseract5`
- `textsnatcher`
- `tika.tests.tika`
- `tika`
- `typ2docx`
- `vimPlugins.openscad-nvim`
- `xarcan`
- `zathuraPkgs.zathura_pdf_mupdf`
- `zathura` = `zathuraPkgs.zathuraWrapper`

### `aarch64-darwin`

✅ → ❌ · 2 packages (1 unique)
- `ocrmypdf` = `python313Packages.ocrmypdf`

❌ → ❌ · 5 packages (4 unique)
- `ccextractor`
- `python313Packages.svgdigitizer`
- `python314Packages.svgdigitizer`
- `tesseract.tests.default` = `tesseract5.tests.default`

🚫 → 🚫 · 10 packages (9 unique)
- `censor`
- `manga-cli`
- `paperless-ngx.tests.paperless`
- `tdarr-node`
- `tdarr-server`
- `tdarr`
- `vimPlugins.openscad-nvim`
- `zathuraPkgs.zathura_pdf_mupdf`
- `zathura` = `zathuraPkgs.zathuraWrapper`

✅ → ✅ · 51 packages (48 unique)
- `browsr`
- `cardimpose` = `python313Packages.cardimpose`
- `invoice2data`
- `libretranslate` = `python313Packages.libretranslate`
- `liteparse`
- `lue`
- `mcomix.tests.version`
- `mcomix`
- `paperless-ngx`
- `pgsrip`
- `plakativ`
- `python313Packages.argos-translate-files`
- `python313Packages.layoutparser`
- `python313Packages.llama-index-readers-file`
- `python313Packages.llama-index-readers-s3`
- `python313Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python313Packages.llm-pdf-to-images`
- `python313Packages.ocrmypdf_16`
- `python313Packages.paddleocr`
- `python313Packages.pdf2docx`
- `python313Packages.pymupdf4llm`
- `python313Packages.pymupdf`
- `python313Packages.pytesseract`
- `python313Packages.pytikz-allefeld`
- `python313Packages.tesserocr`
- `python313Packages.unstructured-inference`
- `python313Packages.videocr`
- `python314Packages.cardimpose`
- `python314Packages.layoutparser`
- `python314Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python314Packages.llm-pdf-to-images`
- `python314Packages.ocrmypdf_16`
- `python314Packages.ocrmypdf`
- `python314Packages.pdf2docx`
- `python314Packages.pymupdf4llm`
- `python314Packages.pymupdf`
- `python314Packages.pytesseract`
- `python314Packages.pytikz-allefeld`
- `python314Packages.tesserocr`
- `python314Packages.unstructured-inference`
- `python314Packages.videocr`
- `rlama`
- `spamassassin`
- `termpdfpy`
- `tesseract` = `tesseract5`
- `tika`
- `typ2docx`
- `unstructured-api`

❔ → ❔ · 1 package
- `tika.tests.tika`
