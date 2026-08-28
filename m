From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-08-28
Date: Fri, 28 Aug 2026 10:00:47 +0000
Message-ID: <557342.patch.414d940b19de@nixpkgs.nixlore.dev>
In-Reply-To: <557342@nixpkgs.nixlore.dev>
References: <557342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557342/commits/414d940b19debdd3e45023a186d79f8af4bb4171
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match Typst Universe as of 2026-08-28, at commit 68b77e01d8e6f97ba8d6be976252d4752152a4fd.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages data source: typst/packages@68b77e0
- Nixpkgs upstream reference: NixOS/nixpkgs@13ebd04
---
 .../typst/typst-packages-from-universe.toml   | 1918 +++++++++++++++++
 1 file changed, 1918 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 8b282ab01a86..a4bce7473dd7 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -98,6 +98,86 @@ license = [
 ]
 homepage = "https://git.sr.ht/~slowjo/typst-abbr"
 
+[abbrev."0.1.7"]
+url = "https://packages.typst.org/preview/abbrev-0.1.7.tar.gz"
+hash = "sha256-BNg9prcMY2683lwfBPlcqHYETKp2nxleGqEO45suYtY="
+typstDeps = []
+description = "Create and manage abbreviations in your documents"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/girasole123/Abbrev"
+
+[abbrev."0.1.6"]
+url = "https://packages.typst.org/preview/abbrev-0.1.6.tar.gz"
+hash = "sha256-6rskqBKyhiTXteNkvudDhJNTm19taPvDtBVjbpKYgxk="
+typstDeps = []
+description = "Create and manage abbreviations in your documents"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/girasole123/Abbrev"
+
+[abbrev."0.1.5"]
+url = "https://packages.typst.org/preview/abbrev-0.1.5.tar.gz"
+hash = "sha256-m8m1gOBbIyBuh5OloE/6IZxgWDeM7wKt4Y6RILnjRSE="
+typstDeps = []
+description = "Create and manage abbreviations in your documents"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/girasole123/Abbrev"
+
+[abbrev."0.1.4"]
+url = "https://packages.typst.org/preview/abbrev-0.1.4.tar.gz"
+hash = "sha256-M6viS4UJOJn6Gv/QYmqiWrq0El4KM/TEUbxCzyjGRJI="
+typstDeps = []
+description = "Create and manage abbreviations in your documents"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/girasole123/Abbrev"
+
+[abbrev."0.1.3"]
+url = "https://packages.typst.org/preview/abbrev-0.1.3.tar.gz"
+hash = "sha256-OIoG/8fJgno52d17UpFK4W2kGWAkFhNP4fR791EhITs="
+typstDeps = []
+description = "Create and manage abbreviations in your documents"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/girasole123/Abbrev"
+
+[abbrev."0.1.2"]
+url = "https://packages.typst.org/preview/abbrev-0.1.2.tar.gz"
+hash = "sha256-DqUbpD6FkAZ/X+EyGUDmjZKGTM2jL5/kOY2JY9MkEuE="
+typstDeps = []
+description = "Create and manage abbreviations in your documents"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/girasole123/Abbrev"
+
+[abbrev."0.1.1"]
+url = "https://packages.typst.org/preview/abbrev-0.1.1.tar.gz"
+hash = "sha256-iIGegaPmex1BDiTqy36HOPLiq0hmVbCvXpWEMjWXB+c="
+typstDeps = []
+description = "Create and manage abbreviations in your documents"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/girasole123/Abbrev"
+
+[abbrev."0.1.0"]
+url = "https://packages.typst.org/preview/abbrev-0.1.0.tar.gz"
+hash = "sha256-mlQtfnl5gq5Ta6EJiWmh3AzIirRh7iy5xMZv4oyZsS8="
+typstDeps = []
+description = "Create and manage abbreviations in your documents"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/girasole123/Abbrev"
+
 [abiding-ifacconf."0.2.1"]
 url = "https://packages.typst.org/preview/abiding-ifacconf-0.2.1.tar.gz"
 hash = "sha256-2/ddqX3thtyv3FNzgJMR5BD50rqlx7VfZmTdojVuBHE="
@@ -809,6 +889,16 @@ license = [
 ]
 homepage = "https://github.com/a-mhamdi/ailab-isetbz"
 
+[aimesymb."0.1.0"]
+url = "https://packages.typst.org/preview/aimesymb-0.1.0.tar.gz"
+hash = "sha256-IS4L/iyj2RmY70q3wuNElnfH6E0kq9+7AXetbjWQa5U="
+typstDeps = []
+description = "Use AMSa and AMSb designs in mixed-font math equations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AprilGrimoire/aimesymb"
+
 [aio-studi-and-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/aio-studi-and-thesis-0.2.0.tar.gz"
 hash = "sha256-nUWgmzV7hr+8GhqCoq9shi4CVDkXx1/T9piZFoKgZEI="
@@ -2490,6 +2580,16 @@ license = [
 ]
 homepage = "https://github.com/felsenhower/typst-autograph.git"
 
+[automosaic."0.1.0"]
+url = "https://packages.typst.org/preview/automosaic-0.1.0.tar.gz"
+hash = "sha256-yaGg1d0eXZAv4e/FfKuaVzCxlvuO//4no7kX70d05fE="
+typstDeps = []
+description = "Aspect-ratio-preserving nested tree layouts for photo mosaics, with automatic arrangement search"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uspfe/typst-mosaic"
+
 [awesome-mff-cuni."0.1.0"]
 url = "https://packages.typst.org/preview/awesome-mff-cuni-0.1.0.tar.gz"
 hash = "sha256-Iw2kwl07R8vJh3FgZeW61FGNotQQwAY4VFuFhQCVhgk="
@@ -2536,6 +2636,30 @@ license = [
 ]
 homepage = "https://github.com/rezaarezvan/axiomst"
 
+[axodendron."0.1.1"]
+url = "https://packages.typst.org/preview/axodendron-0.1.1.tar.gz"
+hash = "sha256-YvjEeUi8aBSQucDZAaouGAEZlTJMiMSbkdNx+tb8ywM="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Analyze and visualize neuronal morphologies from SWC files"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/axodendron"
+
+[axodendron."0.1.0"]
+url = "https://packages.typst.org/preview/axodendron-0.1.0.tar.gz"
+hash = "sha256-G6C//0Nsuw35Hb7uRs9ROxRcs9KPrq1O7Qcig75rv9A="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Analyze and visualize neuronal morphologies from SWC files"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/axodendron"
+
 [babble-bubbles."0.1.0"]
 url = "https://packages.typst.org/preview/babble-bubbles-0.1.0.tar.gz"
 hash = "sha256-orOm67ydNPmIangnUNiiHiPU6Y5ivQ4KEmCWkFdwdw0="
@@ -3333,6 +3457,16 @@ license = [
 ]
 homepage = "https://github.com/Tikitikitikidesuka/typst-upm-report"
 
+[beautiframe."0.4.5"]
+url = "https://packages.typst.org/preview/beautiframe-0.4.5.tar.gz"
+hash = "sha256-+SJVxd+97tYdo4MYMz/dOhyHKZfVry5dsurNnB15qeY="
+typstDeps = []
+description = "Beautiful theorem-like environments with 9 styles and French math preset"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautiframe"
+
 [beautiframe."0.4.0"]
 url = "https://packages.typst.org/preview/beautiframe-0.4.0.tar.gz"
 hash = "sha256-Ler8KNZmq+GEGewLhKPeEgADDX+ih2ZLoz1EQNCHYg8="
@@ -3825,6 +3959,18 @@ license = [
 ]
 homepage = "https://github.com/daleione/blockcell"
 
+[blockst."0.3.0"]
+url = "https://packages.typst.org/preview/blockst-0.3.0.tar.gz"
+hash = "sha256-1BLxds2Z7DtVMPrJ6YmDx+4eMEbTpUO/HnPi4GQn/EM="
+typstDeps = [
+    "manifesto_0_2_0",
+]
+description = "Render Scratch-style blocks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/blockst"
+
 [blockst."0.2.1"]
 url = "https://packages.typst.org/preview/blockst-0.2.1.tar.gz"
 hash = "sha256-7wufSSdzfR6fGlFrORDuqFyaf670Ae2j/um0W94mKu0="
@@ -4090,6 +4236,24 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."5.0.0"]
+url = "https://packages.typst.org/preview/bookly-5.0.0.tar.gz"
+hash = "sha256-WmGR5m8EVqPdj399fNFdvFm/OZYWu8rO3yvNLSpo5kA="
+typstDeps = [
+    "equate_0_3_3",
+    "hydra_0_6_3",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "suboutline_0_3_1",
+    "subpar_0_2_2",
+]
+description = "A clean, customizable template for writing and publishing structured books with front matter, chapters, and consistent styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
 [bookly."4.1.3"]
 url = "https://packages.typst.org/preview/bookly-4.1.3.tar.gz"
 hash = "sha256-fjWL69uI5/qVtbMldKuiemwKL83BXXsn2Lz0kEBMLtY="
@@ -5153,6 +5317,16 @@ license = [
 ]
 homepage = "https://github.com/TAJD/calendaring"
 
+[calepin."0.1.0"]
+url = "https://packages.typst.org/preview/calepin-0.1.0.tar.gz"
+hash = "sha256-glSfRPXxw4wx4xz03M2gmgfOKg9ixVA99rTC4YWVoSE="
+typstDeps = []
+description = "Computational notebooks and static websites with executable code chunks in R, Python, and Julia"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vincentarelbundock/calepin"
+
 [calepin."0.0.1"]
 url = "https://packages.typst.org/preview/calepin-0.0.1.tar.gz"
 hash = "sha256-W81to8aoLmCYjPucu2XVW/XcSYVTmzypwcTqsLI/cx4="
@@ -5275,6 +5449,16 @@ license = [
 ]
 homepage = "https://github.com/knuesel/callisto"
 
+[calloutly."1.2.0"]
+url = "https://packages.typst.org/preview/calloutly-1.2.0.tar.gz"
+hash = "sha256-kZH/mMGbpeHmpzC1AImPpdbZ6qbCdtg9zBXcVWYhTiU="
+typstDeps = []
+description = "Create customizable Markdown-style Callouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Alpha9463/typst-callout"
+
 [calloutly."1.1.0"]
 url = "https://packages.typst.org/preview/calloutly-1.1.0.tar.gz"
 hash = "sha256-0F6IRJa4trVMSOCNLZ1UzfQ4zmvkP7gxfHL69jk3VdA="
@@ -5417,6 +5601,16 @@ license = [
 ]
 homepage = "https://github.com/SchrodingerBlume/typst-cap-able"
 
+[cardinal-su-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/cardinal-su-thesis-0.1.0.tar.gz"
+hash = "sha256-xlRh6zqZRpSMGtQvdELqnxqjoHwreUETPMd6qRewdSw="
+typstDeps = []
+description = "Ph.D. dissertation or Engineer thesis at Stanford"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayasheth/cardinal-su-thesis"
+
 [cartao."0.2.0"]
 url = "https://packages.typst.org/preview/cartao-0.2.0.tar.gz"
 hash = "sha256-EN47shdewOszij89m1kqWciX9C27PGTIfpJsV29zA+s="
@@ -5469,6 +5663,19 @@ license = [
 ]
 homepage = "https://github.com/jiang131072/casual-szu-report"
 
+[caterpillar."0.1.0"]
+url = "https://packages.typst.org/preview/caterpillar-0.1.0.tar.gz"
+hash = "sha256-RNb090/yhlUR4Mo6i2Qj2gaErEbUzVJY24J6rwbXF+4="
+typstDeps = [
+    "beautiframe_0_4_0",
+    "tidy_0_4_3",
+]
+description = "Parse content to create your own syntactic rules"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-caterpillar"
+
 [catiche."0.1.0"]
 url = "https://packages.typst.org/preview/catiche-0.1.0.tar.gz"
 hash = "sha256-w6odvmwn4ouT7Vx4A1kWg47eob1Xlv/dz85SZM9jjv8="
@@ -5541,6 +5748,16 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-ccicons"
 
+[cekinar."0.1.0"]
+url = "https://packages.typst.org/preview/cekinar-0.1.0.tar.gz"
+hash = "sha256-4hTBVs16twIlk/wAagQuNeA3gfv+DpEIguCwSC0PRGY="
+typstDeps = []
+description = "Slovenian UPN QR payment slips for completing payment orders"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/hpcfzl/cekinar"
+
 [cellpress-unofficial."0.1.1"]
 url = "https://packages.typst.org/preview/cellpress-unofficial-0.1.1.tar.gz"
 hash = "sha256-tcztgYuJ2aezrNldO2A15GA/uYXh7bcKxon0byhDTUY="
@@ -6423,6 +6640,18 @@ license = [
 ]
 homepage = "https://github.com/JeppeKlitgaard/chomp"
 
+[chordish."0.2.3"]
+url = "https://packages.typst.org/preview/chordish-0.2.3.tar.gz"
+hash = "sha256-ZNNvYdrnY7xv48wXqNnoSsMUGnQ0j4F9PptS5XZwhYU="
+typstDeps = [
+    "conchord_0_4_0",
+]
+description = "A simple template for creating guitar and ukulele chord sheets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/soxfox42/chordish"
+
 [chordish."0.2.2"]
 url = "https://packages.typst.org/preview/chordish-0.2.2.tar.gz"
 hash = "sha256-oajeuplN1X9jATQKp/VJYDlDQU+j9AbDwEzw3KhaM9c="
@@ -7153,6 +7382,28 @@ license = [
 ]
 homepage = "https://github.com/ppgsi-lab/classic-ppgsi"
 
+[classic-thesis-uct."0.1.3"]
+url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.3.tar.gz"
+hash = "sha256-WhueF8XXUzbgsQU5cfqIfsadJxxDlPI9H1G/h+GYGbM="
+typstDeps = []
+description = "PhD thesis at the University of Cape Town in the Classic Thesis tradition"
+license = [
+    "GPL-2.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/james-hepworth/classic-thesis-uct"
+
+[classic-thesis-uct."0.1.2"]
+url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.2.tar.gz"
+hash = "sha256-QWPtdFBpTWQ0p5bPSBoeZaRXCBryN9kGY/821+B2o3g="
+typstDeps = []
+description = "PhD thesis at the University of Cape Town in the Classic Thesis tradition"
+license = [
+    "GPL-2.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/james-hepworth/classic-thesis-uct"
+
 [classic-thesis-uct."0.1.1"]
 url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.1.tar.gz"
 hash = "sha256-LXxM8JARS/v/X0IwmpKFXdSMlB9wJTxbWfFL0C0Z3Xk="
@@ -7478,6 +7729,20 @@ license = [
 ]
 homepage = "https://github.com/TomPlanche/clean-cnam-template"
 
+[clean-dhbw."0.6.0"]
+url = "https://packages.typst.org/preview/clean-dhbw-0.6.0.tar.gz"
+hash = "sha256-jyC/gDNNk3H9znOu9Lh9FJyMonZ/Q9zwUoYjCJQzA+E="
+typstDeps = [
+    "codelst_2_0_2",
+    "glossarium_0_5_10",
+    "hydra_0_6_2",
+]
+description = "A Typst Template for DHBW"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/roland-KA/clean-dhbw-typst-template"
+
 [clean-dhbw."0.5.0"]
 url = "https://packages.typst.org/preview/clean-dhbw-0.5.0.tar.gz"
 hash = "sha256-tx5RLraOj+CQXMAnXxUL+WQcKIMymNldv9N/r8iBmFc="
@@ -7986,6 +8251,21 @@ license = [
 ]
 homepage = "https://github.com/sebaseb98/clean-math-thesis"
 
+[clean-othaw."0.3.7"]
+url = "https://packages.typst.org/preview/clean-othaw-0.3.7.tar.gz"
+hash = "sha256-efJTz3Jo1Rvz+fDQV+Pbt/VgEhgK8JrikYc0ifgPbb0="
+typstDeps = [
+    "codelst_2_0_2",
+    "glossarium_0_5_6",
+    "hydra_0_6_1",
+    "muchpdf_0_1_2",
+]
+description = "Thesis at OTH Amberg-Weiden"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/ruebe5w/clean-othaw"
+
 [clean-othaw."0.3.6"]
 url = "https://packages.typst.org/preview/clean-othaw-0.3.6.tar.gz"
 hash = "sha256-Ib8YLb136qPfYY4GJnnYFL68UwcCeb2ayv5n0bMU6jc="
@@ -9006,6 +9286,22 @@ license = [
 ]
 homepage = "https://github.com/micheledusi/Combo"
 
+[community-cnam-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/community-cnam-thesis-0.1.1.tar.gz"
+hash = "sha256-oxGKFwM69jYl4niJsRVhhzpPPDduERuM2UG18f8P+AY="
+typstDeps = [
+    "bookly_5_0_0",
+    "cheq_0_4_0",
+    "lovelace_0_3_1",
+    "marginalia_0_3_1",
+    "zebraw_0_6_3",
+]
+description = "Template for writing theses of Cnam"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/community-cnam-thesis"
+
 [community-cnam-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/community-cnam-thesis-0.1.0.tar.gz"
 hash = "sha256-iy5QmU8j+3Ch/ufX/stXh6GMCmNsy1p+FosmlfLFm8w="
@@ -9101,6 +9397,16 @@ license = [
 ]
 homepage = "https://github.com/shonk-software/community-ostfalia-thesis"
 
+[community-pens-report."0.1.0"]
+url = "https://packages.typst.org/preview/community-pens-report-0.1.0.tar.gz"
+hash = "sha256-gdPQBVC0VrV4O3UOAENO9Sg2+OVdhHLLHkWYkKgXdbM="
+typstDeps = []
+description = "Final project report at Politeknik Elektronika Negeri Surabaya (PENS"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/azzamjhd/community-pens-report"
+
 [commute."0.3.0"]
 url = "https://packages.typst.org/preview/commute-0.3.0.tar.gz"
 hash = "sha256-HmdNs0aGWjv76Fa6HvSc6xijfKIyQx/75TT9Ui5Uo04="
@@ -9300,6 +9606,46 @@ license = [
 ]
 homepage = "https://github.com/ODAncona/confusion-matrix"
 
+[conic-toan."0.3.6"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.6.tar.gz"
+hash = "sha256-vZ/Ok/0+YDJqb72nu/MNYKRyu7WZ0yLNPvukW6ovmtQ="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
+[conic-toan."0.3.5"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.5.tar.gz"
+hash = "sha256-uVEypjBoetXaJbQcO5R0fgsx8R1D2ImPIBxrcD88WnI="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
+[conic-toan."0.3.4"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.4.tar.gz"
+hash = "sha256-1bml03WFC+YBTf9wbnOiEuOIhM+jVa1/zUBcwqaqKgE="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
+[conic-toan."0.3.3"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.3.tar.gz"
+hash = "sha256-/pB+EA0+rY/eGxQ85C7Xlq4iy2RSMshj8dSt8hu9IAk="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
 [conic-toan."0.3.2"]
 url = "https://packages.typst.org/preview/conic-toan-0.3.2.tar.gz"
 hash = "sha256-cbYqa8bUsPq6pOBToXK9A8iCWoUO2nxBuXa/eEHeup4="
@@ -9741,6 +10087,18 @@ license = [
 ]
 homepage = "https://github.com/hpdell/ctyp"
 
+[ctz-euclide."0.3.0"]
+url = "https://packages.typst.org/preview/ctz-euclide-0.3.0.tar.gz"
+hash = "sha256-ES55rmM8ZLvy/h3mPwSy/3fRmpavFYjNp/GzxSSfVQo="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Euclidean geometry constructions and drawing, a port of the LaTeX tkz-euclide package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-ctz-euclide"
+
 [ctz-euclide."0.2.0"]
 url = "https://packages.typst.org/preview/ctz-euclide-0.2.0.tar.gz"
 hash = "sha256-WogIAB8HkAcHRP36khFs6kWEej/vROs/LlcpEzdobSA="
@@ -10315,6 +10673,16 @@ license = [
 ]
 homepage = "https://github.com/Otto-AA/dashy-todo"
 
+[datehog."0.1.1"]
+url = "https://packages.typst.org/preview/datehog-0.1.1.tar.gz"
+hash = "sha256-sGhaHzOHMPlC9Ko36b+dQ/lk//A+3OW6Fbeed/CaPCA="
+typstDeps = []
+description = "Date parsing and epoch arithmetic"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zral0kh/datehog"
+
 [dati-basati."0.1.0"]
 url = "https://packages.typst.org/preview/dati-basati-0.1.0.tar.gz"
 hash = "sha256-Zkhz3Q9/t234Sknc6czzI26euRPv0a4NWSTmnkJZBxQ="
@@ -10507,6 +10875,16 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/typst-debug-city"
 
+[decasify."0.11.4"]
+url = "https://packages.typst.org/preview/decasify-0.11.4.tar.gz"
+hash = "sha256-uyXiHzXNaQB9rNe/DzMt6Z27xglFDRkq/LaaJlJMsjk="
+typstDeps = []
+description = "Locale and style-guide aware text casing functions for natural language prose"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/alerque/decasify"
+
 [decasify."0.11.3"]
 url = "https://packages.typst.org/preview/decasify-0.11.3.tar.gz"
 hash = "sha256-1lp39se+LMexQuikdREu1CKxVq2kOsIiqlhVAR/5Hpg="
@@ -10748,6 +11126,24 @@ license = [
 ]
 homepage = "https://github.com/ecomaikgolf/typst-isec-master-thesis-template/"
 
+[definitely-not-tue-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/definitely-not-tue-thesis-0.1.0.tar.gz"
+hash = "sha256-vCGDiIJCUwIPR437Y4QklwUU0WZ3UPvmBeBU4hUMevA="
+typstDeps = [
+    "cetz_0_5_2",
+    "drafting_0_2_2",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "i-figured_0_2_4",
+    "in-dexter_0_7_2",
+    "retrofit_0_2_0",
+]
+description = "An unofficial, community-built thesis template in the TU/e house style"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/alikaansun/TUe_typst_thesis_template"
+
 [definitely-not-tuw-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/definitely-not-tuw-thesis-0.2.0.tar.gz"
 hash = "sha256-iCD1hRTNh+5ok8+QRCwRbNIZN/SwqdE4i566zYExHJ8="
@@ -10911,6 +11307,22 @@ license = [
     "MIT-0",
 ]
 
+[dhbw-oderso."2.4.0"]
+url = "https://packages.typst.org/preview/dhbw-oderso-2.4.0.tar.gz"
+hash = "sha256-qlKEZ7vVY2nQujhkJlKe0aaTpR78tIhqVRtV11QxREw="
+typstDeps = [
+    "codly_1_3_0",
+    "drafting_0_2_2",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "linguify_0_5_0",
+]
+description = "All kinds of theses at DHBW and IHK"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dhbw-typst/oderso-template"
+
 [dhbw-oderso."2.3.0"]
 url = "https://packages.typst.org/preview/dhbw-oderso-2.3.0.tar.gz"
 hash = "sha256-gCyXWsz7Yzmh5I2poE/KMtS0G3IiKx6AQWTP1H18Pt8="
@@ -11298,6 +11710,24 @@ license = [
 ]
 homepage = "https://github.com/ParaN3xus/digestify"
 
+[digidraw."0.9.3"]
+url = "https://packages.typst.org/preview/digidraw-0.9.3.tar.gz"
+hash = "sha256-jkP0kbUblXRw7fCxJDy4QgM6X9i3MzvsqjMLZvxWQV8="
+typstDeps = [
+    "alertoni_1_0_0",
+    "cetz_0_5_2",
+    "chribel_1_2_0",
+    "cmarker_0_1_10",
+    "tableau-icons_0_344_0",
+    "tidy_0_4_3",
+    "tiptoe_0_4_0",
+]
+description = "Drawing digital timing diagrams with style and (almost all of) the WaveDrom syntax"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-digidraw"
+
 [digidraw."0.9.2"]
 url = "https://packages.typst.org/preview/digidraw-0.9.2.tar.gz"
 hash = "sha256-5zjaQF5VludfGiYTOH/u1iphWIcMtNzd1jgaoSwWzB0="
@@ -11496,6 +11926,28 @@ license = [
     "MIT",
 ]
 
+[dorodango."0.2.0"]
+url = "https://packages.typst.org/preview/dorodango-0.2.0.tar.gz"
+hash = "sha256-AcnuSXHRThxuWjpyuGRKxHfJtq2lISkxlmGk4libeOQ="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "dorodango: a package for drawing squircles"
+license = [
+    "MIT",
+]
+
+[dorodango."0.1.0"]
+url = "https://packages.typst.org/preview/dorodango-0.1.0.tar.gz"
+hash = "sha256-2IHpqOMGtDeE7XmcZrbOl69B8OrUQm+luFqpbYZ9Uu8="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "dorodango: a package for drawing squircles"
+license = [
+    "MIT",
+]
+
 [dovenv."0.1.0"]
 url = "https://packages.typst.org/preview/dovenv-0.1.0.tar.gz"
 hash = "sha256-H0yY6dW6FwFTkTE6K8A0UmjSbPbIFuh+RH2ggD6JbZw="
@@ -11723,6 +12175,32 @@ license = [
 ]
 homepage = "https://github.com/kn0kh/easy-abi-ausarbeitung"
 
+[easy-hgb-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/easy-hgb-thesis-0.2.1.tar.gz"
+hash = "sha256-aBfZSoLxTJ3A8LaDOzNWhSdkVggEKBfIXKIluPZVhqQ="
+typstDeps = [
+    "datify_1_3_0",
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor's, master's thesis or protocols for the FH Upper Austria, especially campus Hagenberg"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/TimerErTim/hagenberg-thesis-typst"
+
+[easy-hgb-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/easy-hgb-thesis-0.2.0.tar.gz"
+hash = "sha256-r9/ZADTm2NdPN0EenHigv6VohE71y+9UKnICuyLSOsc="
+typstDeps = [
+    "datify_1_3_0",
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor's, master's thesis or protocols for the FH Upper Austria, especially campus Hagenberg"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/TimerErTim/hagenberg-thesis-typst"
+
 [easy-hgb-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/easy-hgb-thesis-0.1.0.tar.gz"
 hash = "sha256-J4Vw3/4nD8qjz+3D3xzrSKALbmaMWtCVFc6m8JZPEbY="
@@ -11788,6 +12266,20 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[easy-wi-hwr."0.1.3"]
+url = "https://packages.typst.org/preview/easy-wi-hwr-0.1.3.tar.gz"
+hash = "sha256-6MQykfKe5b3xYbBIoLDRRTeazmmavDsY0TeXZ4x+DVU="
+typstDeps = [
+    "glossarium_0_5_10",
+    "linguify_0_5_0",
+    "mmdr_0_2_2",
+]
+description = "Paper template for HWR Berlin (Wirtschaftsinformatik"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lultoni/easy-wi-hwr"
+
 [easy-wi-hwr."0.1.2"]
 url = "https://packages.typst.org/preview/easy-wi-hwr-0.1.2.tar.gz"
 hash = "sha256-SzbOoiEBE2xXfQhMvWdZ+8YxtpXR0DJDraXd4+laIUE="
@@ -12728,6 +13220,16 @@ license = [
     "GPL-3.0-or-later",
 ]
 
+[endfield-doc."0.1.2"]
+url = "https://packages.typst.org/preview/endfield-doc-0.1.2.tar.gz"
+hash = "sha256-XeAR4WF1vTYe+x8Fk+Fmeyf5jRcNAbORWINadWBlqrM="
+typstDeps = []
+description = "A4 document theme styled after the Arknights: Endfield aesthetic"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ives-Natsume/typst-endfield-doc-theme.git"
+
 [endfield-doc."0.1.1"]
 url = "https://packages.typst.org/preview/endfield-doc-0.1.1.tar.gz"
 hash = "sha256-xruMhvMEVHx2aglikhTZwMyV5sLJIzS0Usaf9m08e+Y="
@@ -12760,6 +13262,19 @@ license = [
 ]
 homepage = "https://github.com/pawawa-pururun/energy-dia"
 
+[enja-bib."0.2.0"]
+url = "https://packages.typst.org/preview/enja-bib-0.2.0.tar.gz"
+hash = "sha256-CpDxJK9cvikVmCc4WvcktVoTPtQejVfBVlV7FT8BnwI="
+typstDeps = [
+    "auto-jrubby_0_3_4",
+    "citegeist_0_3_1",
+]
+description = "A package for handling BibTeX that includes both English and Japanese"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tkrhsmt/typst-BibTeX-jp"
+
 [enja-bib."0.1.0"]
 url = "https://packages.typst.org/preview/enja-bib-0.1.0.tar.gz"
 hash = "sha256-JJNYAVj8FM+rf8EpjHiF3sPSjDKIjTn5UpDZ1Qqe5yI="
@@ -13028,6 +13543,17 @@ license = [
 ]
 homepage = "https://github.com/EsotericSquishyy/ergo"
 
+[eskd-drafting."0.1.0"]
+url = "https://packages.typst.org/preview/eskd-drafting-0.1.0.tar.gz"
+hash = "sha256-wR3qHKTd3LeGfLxDLzAhBDhVe4cbEAICAG9X7mOR/vw="
+typstDeps = []
+description = "Draft ESKD technical drawings and documentation layouts"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/runasexe/eskd-drafting"
+
 [esotefy."1.0.0"]
 url = "https://packages.typst.org/preview/esotefy-1.0.0.tar.gz"
 hash = "sha256-Yaex2nIpddDiJoTyV0Sl7oWltnxD4MfSIHoNbQuFv+s="
@@ -13038,6 +13564,17 @@ license = [
 ]
 homepage = "git@github.com:Thumuss/brainfuck.git"
 
+[ethz-cadmo-inspired-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/ethz-cadmo-inspired-thesis-0.2.0.tar.gz"
+hash = "sha256-GWx3tkQDhViKJ19Xt7I/BeMgckD2lYjLPM+PXrCCW0U="
+typstDeps = [
+    "wordometer_0_1_5",
+]
+description = "Thesis inspired by the ETHZ CADMO group"
+license = [
+    "MIT",
+]
+
 [ethz-cadmo-inspired-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/ethz-cadmo-inspired-thesis-0.1.0.tar.gz"
 hash = "sha256-mDZleaAZ5qHgtrZufME7Hv9xmqpAqHrSeGVZe1jQ8wQ="
@@ -13273,6 +13810,32 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/exemel"
 
+[exercise-bank."0.6.3"]
+url = "https://packages.typst.org/preview/exercise-bank-0.6.3.tar.gz"
+hash = "sha256-IUXanpSZDisePhtgRbTfSimxtg/mZ3RG7mKPZnHv/sk="
+typstDeps = [
+    "tiaoma_0_3_0",
+    "wrap-it_0_1_1",
+]
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
+[exercise-bank."0.6.2"]
+url = "https://packages.typst.org/preview/exercise-bank-0.6.2.tar.gz"
+hash = "sha256-9jrZdquCfI/bDAUHB/eRm4MXx+rrtflsZmClsqkCc5k="
+typstDeps = [
+    "tiaoma_0_3_0",
+    "wrap-it_0_1_1",
+]
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
 [exercise-bank."0.6.1"]
 url = "https://packages.typst.org/preview/exercise-bank-0.6.1.tar.gz"
 hash = "sha256-+ZzncBWAEE/D8+iHiBGw05FXJL9ws3aPGZqUDxu0zKs="
@@ -13409,6 +13972,26 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-xml-table-parser"
 
+[exp-resume."0.1.2"]
+url = "https://packages.typst.org/preview/exp-resume-0.1.2.tar.gz"
+hash = "sha256-w5nQbLaXfD+9+MEU0FlHy5e5OaDQwr0kdmCCpRtoLuc="
+typstDeps = []
+description = "ATS-friendly resume with configurable sections and contact links"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/tahzeer/exp-resume-template"
+
+[exp-resume."0.1.1"]
+url = "https://packages.typst.org/preview/exp-resume-0.1.1.tar.gz"
+hash = "sha256-UcAgWAdFeFdADSWiCAdUvygr0o3ImGmGRFflg3NlZRY="
+typstDeps = []
+description = "ATS-friendly resume with configurable sections and contact links"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/tahzeer/exp-resume-template"
+
 [exzellenz-tum-thesis."0.2.1"]
 url = "https://packages.typst.org/preview/exzellenz-tum-thesis-0.2.1.tar.gz"
 hash = "sha256-Pf2StcgjknXNI4JbpNnEnv4O2N+e2tAQiYVJV6zm3q0="
@@ -13927,6 +14510,33 @@ license = [
 ]
 homepage = "https://github.com/yangyuchenhahaha/-typst-"
 
+[fei-thesis."0.0.2"]
+url = "https://packages.typst.org/preview/fei-thesis-0.0.2.tar.gz"
+hash = "sha256-1yVlrzSMbLGEzVZHq+U1WEI4fdqw3yfw5qjyVeM4mZM="
+typstDeps = [
+    "abbr_0_3_1",
+    "chemformula_0_1_3",
+    "mitex_0_2_7",
+    "numbly_0_1_0",
+    "physica_0_9_8",
+]
+description = "Official template for writing thesis on Slovak University of Technology in Bratislava Faculty of Electrical Engineering and Information Technology  (STU FEI"
+license = [
+    "MIT",
+]
+
+[fernmind."0.1.0"]
+url = "https://packages.typst.org/preview/fernmind-0.1.0.tar.gz"
+hash = "sha256-x4qTTCf8gyEd4dgu/GkPFcV2iHzEKhM/hZ7rbzVpSSo="
+typstDeps = [
+    "cuti_0_4_0",
+    "tablem_0_3_0",
+]
+description = "Forest-green theme for Chinese documents with light and dark modes"
+license = [
+    "MIT",
+]
+
 [ferrmat."0.1.2"]
 url = "https://packages.typst.org/preview/ferrmat-0.1.2.tar.gz"
 hash = "sha256-qiMKwxldWpW0nPtggaGu/TISLPJ5W5hTVPmWriySDzo="
@@ -14112,6 +14722,16 @@ license = [
 ]
 homepage = "https://github.com/gauthamrmn/fibber"
 
+[ficons."0.1.0"]
+url = "https://packages.typst.org/preview/ficons-0.1.0.tar.gz"
+hash = "sha256-Wr8olFNzvBSOp3cjOuTSNvm6f0t3gly18VElvMq9Y6o="
+typstDeps = []
+description = "Open source vector icons"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BalderHolst/typst-feather-icons"
+
 [fig-plucker."0.1.0"]
 url = "https://packages.typst.org/preview/fig-plucker-0.1.0.tar.gz"
 hash = "sha256-RhOEdnOB1oa4p9RC9vuW8j3Zxfl7k0q/uyoxLNZRXWQ="
@@ -15176,6 +15796,19 @@ license = [
 ]
 homepage = "https://github.com/Brndan/lettre"
 
+[forum-acusticum-2026."0.1.1"]
+url = "https://packages.typst.org/preview/forum-acusticum-2026-0.1.1.tar.gz"
+hash = "sha256-48/DTWeE1df0YccJi6wbLzqRuNrslO/hDc32u1w2asc="
+typstDeps = [
+    "pubmatter_0_2_2",
+    "unify_0_8_1",
+]
+description = "Proceedings of the EAA Forum Acusticum 2026 conference in Graz, Austria"
+license = [
+    "MIT",
+]
+homepage = "https://git.iem.at/fa26-templates/fa26-typst-template"
+
 [forum-acusticum-2026."0.1.0"]
 url = "https://packages.typst.org/preview/forum-acusticum-2026-0.1.0.tar.gz"
 hash = "sha256-41a7WuO6FdbApZP3n7mhv7+m4pkwDjtw1wAFdzCBNqo="
@@ -15389,6 +16022,26 @@ license = [
 ]
 homepage = "https://github.com/Freezy727/freeCV"
 
+[fretwork."0.3.0"]
+url = "https://packages.typst.org/preview/fretwork-0.3.0.tar.gz"
+hash = "sha256-ZMyRDg4SgFVYNUooVDJlx+V2cjhS8iQgEoR2hOiSFk8="
+typstDeps = []
+description = "Publication-quality guitar tablature: rhythm stems, technique symbols and ASCII tab import"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://github.com/snaggen/fretwork"
+
+[fretwork."0.2.0"]
+url = "https://packages.typst.org/preview/fretwork-0.2.0.tar.gz"
+hash = "sha256-NLpBquTDO47vtmtFQaWPS3DVPSsVE/IHlvJQpbn5l2w="
+typstDeps = []
+description = "Publication-quality guitar tablature: rhythm stems, technique symbols and ASCII tab import"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://github.com/snaggen/fretwork"
+
 [fretwork."0.1.0"]
 url = "https://packages.typst.org/preview/fretwork-0.1.0.tar.gz"
 hash = "sha256-MbaLrlJnFLWrBpII1/LVInda6gVL0AB96zAPNzblc+o="
@@ -15519,6 +16172,16 @@ license = [
 ]
 homepage = "https://github.com/ludwig-austermann/typst-funarray"
 
+[functable."0.2.0"]
+url = "https://packages.typst.org/preview/functable-0.2.0.tar.gz"
+hash = "sha256-3prNOrse9JF0ljHXBjtDm32OmoXU/2k1pjcSx7kZyog="
+typstDeps = []
+description = "Sign, variation, and convexity tables in the French tkz-tab style, plus value tables (tableaux de valeurs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-functable"
+
 [functable."0.1.0"]
 url = "https://packages.typst.org/preview/functable-0.1.0.tar.gz"
 hash = "sha256-aaFdzAm8CiB1gfPDAWDJqz8saza4nXR8xa15TtN8Gn8="
@@ -15599,6 +16262,18 @@ license = [
     "GPL-3.0-or-later",
 ]
 
+[g-exam."0.4.5"]
+url = "https://packages.typst.org/preview/g-exam-0.4.5.tar.gz"
+hash = "sha256-UoEVJb6KqpKYjcUKR1njw9mCeXi0PXVitH+N1bFAM+o="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Create exams with student information, grade chart, score control, questions, and sub-questions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MatheSchool/typst-g-exam"
+
 [g-exam."0.4.4"]
 url = "https://packages.typst.org/preview/g-exam-0.4.4.tar.gz"
 hash = "sha256-yQxwV6uSj38UKRDvfNR9IUkmsYGtGbxfBr6pj1ebMKg="
@@ -17192,6 +17867,18 @@ license = [
 ]
 homepage = "https://github.com/jbirnick/typst-great-theorems"
 
+[gribouille."0.7.0"]
+url = "https://packages.typst.org/preview/gribouille-0.7.0.tar.gz"
+hash = "sha256-e5IozoqtmitNcbvJ/oMNXC1ReY8Wjn7gKG4zO/Ffj/I="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
 [gribouille."0.6.0"]
 url = "https://packages.typst.org/preview/gribouille-0.6.0.tar.gz"
 hash = "sha256-qOgyA6C2rZwdVj+UVXpYglphNp3ecU5xJ3eekOgz73I="
@@ -17809,6 +18496,16 @@ license = [
     "MIT",
 ]
 
+[hanko-kitei."0.1.0"]
+url = "https://packages.typst.org/preview/hanko-kitei-0.1.0.tar.gz"
+hash = "sha256-/sQVW+StUlqP4vdcvl1fF5NcuUjTOSZlaTg9OKJjm9U="
+typstDeps = []
+description = "Japanese workplace regulations with automatic numbering"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/liquidcatmofu/typst-hanko-kitei"
+
 [hannes-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/hannes-thesis-0.1.0.tar.gz"
 hash = "sha256-MVv9O8FR6jJGQ6nNJjnwkNz8Lj+CC9bThWHZ6zsdkac="
@@ -19594,6 +20291,26 @@ license = [
 ]
 homepage = "https://github.com/RubixDev/typst-i-figured"
 
+[iarticle."0.1.1"]
+url = "https://packages.typst.org/preview/iarticle-0.1.1.tar.gz"
+hash = "sha256-n1RaBFCadyB23ri8pIA9EDA6Qe0KVkHnITb7Jzz4D+I="
+typstDeps = []
+description = "i18n-aware article and report templates"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hideo67/iarticle"
+
+[iarticle."0.1.0"]
+url = "https://packages.typst.org/preview/iarticle-0.1.0.tar.gz"
+hash = "sha256-v7v/ljL3NV0jmHaULG9gMEp1PkytUXkW80+VA7bIVmU="
+typstDeps = []
+description = "i18n-aware article and report templates"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hideo67/iarticle"
+
 [ibanator."0.1.0"]
 url = "https://packages.typst.org/preview/ibanator-0.1.0.tar.gz"
 hash = "sha256-d9H+0Cc03IzLCWHVSzqT41xYUTwN0qQryb4SAYtaQQU="
@@ -20220,6 +20937,26 @@ license = [
     "MIT",
 ]
 
+[implicplot."0.2.0"]
+url = "https://packages.typst.org/preview/implicplot-0.2.0.tar.gz"
+hash = "sha256-9gUtRr9Y/0jO+qv7mZJ0BflwnNCIdZl8lJl8H66ode0="
+typstDeps = []
+description = "Rigorous implicit-relation plotting: pixel rasters by interval arithmetic, and curves traced with a guaranteed topology"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/uwni/implicplot"
+
+[implicplot."0.1.0"]
+url = "https://packages.typst.org/preview/implicplot-0.1.0.tar.gz"
+hash = "sha256-2nBDPwAo6NVo3n8oKs8TMANY/F54BLip+4w/84m7EKc="
+typstDeps = []
+description = "Rigorous implicit-relation plotting: pixel rasters by interval arithmetic, and curves traced with a guaranteed topology"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/uwni/implicplot"
+
 [imprecv."1.0.1"]
 url = "https://packages.typst.org/preview/imprecv-1.0.1.tar.gz"
 hash = "sha256-q0y6QunluYMFNTJKlUqFheRDKzkQ7L7cuOKCX37/PXU="
@@ -20545,6 +21282,16 @@ license = [
 ]
 homepage = "https://github.com/euwbah/intextual"
 
+[intl-math."0.1.0"]
+url = "https://packages.typst.org/preview/intl-math-0.1.0.tar.gz"
+hash = "sha256-+Kr75Uj7vdnuDOLGdOZlYQ5iW3/PoPDhG3fyc4di+CM="
+typstDeps = []
+description = "Math operators that print in the document's language: you write sin(x) and it typesets sen(x) in Spanish, sin(x) in English. New languages can be added without forking"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/intl-math"
+
 [intsketcher."0.5.0"]
 url = "https://packages.typst.org/preview/intsketcher-0.5.0.tar.gz"
 hash = "sha256-4pWeSY/zHRWzSVZ7JZiD7CW2i3Z2XLK1QqrzIWcAHKo="
@@ -20567,6 +21314,16 @@ license = [
 ]
 homepage = "https://github.com/ck3d/typst2commonmark"
 
+[invaria."0.2.0"]
+url = "https://packages.typst.org/preview/invaria-0.2.0.tar.gz"
+hash = "sha256-3HIT/a28XqsGOF1/0UQdPA3tCgk5/zsEISYgV2gKRRk="
+typstDeps = []
+description = "Access to (physical) constants and their associated metadata"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/q-wertz/invaria"
+
 [invicta-thesis."1.1.0"]
 url = "https://packages.typst.org/preview/invicta-thesis-1.1.0.tar.gz"
 hash = "sha256-VJAA89Y1si6Tt0r/QygREJTDYQglXzpEBYSqe3AxDb0="
@@ -20597,6 +21354,21 @@ license = [
 ]
 homepage = "https://github.com/ad-si/invoice-maker"
 
+[invoice-pro."0.4.1"]
+url = "https://packages.typst.org/preview/invoice-pro-0.4.1.tar.gz"
+hash = "sha256-NI4v5jlM/GN2flF4Ctc44ggNGsr9xQXvIwUQu1aBqWE="
+typstDeps = [
+    "ibanator_0_1_0",
+    "letter-pro_3_0_0",
+    "loom_0_1_1",
+    "sepay_0_1_1",
+]
+description = "A professional, DIN 5008 compliant invoice template with automatic calculations, EPC-QR-Code (GiroCode), and ZUGFeRD e-invoicing support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/invoice-pro"
+
 [invoice-pro."0.4.0"]
 url = "https://packages.typst.org/preview/invoice-pro-0.4.0.tar.gz"
 hash = "sha256-JUS7thdGes0RBM4kEu6MxyBL8rTv3B6ynAEJcgjecBg="
@@ -22478,6 +23250,16 @@ license = [
     "MIT",
 ]
 
+[kinetic-kit."0.1.0"]
+url = "https://packages.typst.org/preview/kinetic-kit-0.1.0.tar.gz"
+hash = "sha256-4CAenShsYyuRVEjrCwPdhqM3+H/Ebhxq3pw3IrwaZyI="
+typstDeps = []
+description = "Doctoral, Bachelor's and Master's theses at the Karlsruhe Institute of Technology"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ll-nick/kinetic-kit"
+
 [kino."0.1.0"]
 url = "https://packages.typst.org/preview/kino-0.1.0.tar.gz"
 hash = "sha256-jdKv+Zh/RoxsZnI3nNnWJHQnawOpaXxu5bKwxxb4yp4="
@@ -22669,6 +23451,23 @@ license = [
 ]
 homepage = "https://github.com/Harry-Chen/kouhu"
 
+[kthesis."0.1.8"]
+url = "https://packages.typst.org/preview/kthesis-0.1.8.tar.gz"
+hash = "sha256-9kIcfM2S7xhrJRLcxd/wz0Buv0skRg6qWid0vR7+LV4="
+typstDeps = [
+    "glossarium_0_5_10",
+    "headcount_0_1_1",
+    "hydra_0_6_3",
+    "linguify_0_5_0",
+    "valkyrie_0_2_2",
+]
+description = "Unofficial thesis template for KTH Royal Institute of Technology"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/RafDevX/kthesis-typst"
+
 [kthesis."0.1.7"]
 url = "https://packages.typst.org/preview/kthesis-0.1.7.tar.gz"
 hash = "sha256-5lj6fk+LR7ySDT0CwK4wAy1OrwtEOkJAuoLonDuOxpY="
@@ -22808,6 +23607,20 @@ license = [
 ]
 homepage = "https://github.com/ludwig-austermann/kuddle"
 
+[kulemt."2.2.0"]
+url = "https://packages.typst.org/preview/kulemt-2.2.0.tar.gz"
+hash = "sha256-DiVffg1pLqnJfAGJVxFWm81/TUqf5jeqiCBD2g8zklY="
+typstDeps = [
+    "hydra_0_6_3",
+]
+description = "Master's thesis at KU Leuven's engineering faculty"
+license = [
+    "LPPL-1.3c",
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://gitlab.kuleuven.be/oo-firw/student-resources/firw-master-thesis-template"
+
 [kunskap."0.1.0"]
 url = "https://packages.typst.org/preview/kunskap-0.1.0.tar.gz"
 hash = "sha256-drCRPbJP5vdJ1/oAcEVVlt8/UO+eHVH+GYRAsvJQYlg="
@@ -22930,6 +23743,30 @@ license = [
 ]
 homepage = "https://github.com/luca-schlecker/typst-lambdabus"
 
+[lamportian-dramatis."0.2.0"]
+url = "https://packages.typst.org/preview/lamportian-dramatis-0.2.0.tar.gz"
+hash = "sha256-nZ332smBDIn/IE5cT+POJuZhn3gFJcGGqNUpyFaEc3c="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw Lamport diagrams of replicas exchanging messages (with all the drama it entails"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mvaled/lamportian-dramatis"
+
+[lamportian-dramatis."0.1.0"]
+url = "https://packages.typst.org/preview/lamportian-dramatis-0.1.0.tar.gz"
+hash = "sha256-n6TUxMUCYg+/hPBoc0l6lbiKBCWmPFR3LSEX9rplp80="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw Lamport diagrams of replicas exchanging messages (with all the drama it entails"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mvaled/lamportian-dramatis"
+
 [larnt."0.1.0"]
 url = "https://packages.typst.org/preview/larnt-0.1.0.tar.gz"
 hash = "sha256-1w1uzJywcgntnVcOz7p3seWQwp1/JZdn1LYYfpUINFw="
@@ -23457,6 +24294,16 @@ license = [
 ]
 homepage = "https://github.com/Sematre/typst-letter-pro"
 
+[letterloom."3.0.1"]
+url = "https://packages.typst.org/preview/letterloom-3.0.1.tar.gz"
+hash = "sha256-+rbqcwvUVQRVr3WizAUE921DueYkPInrvggfJlRJmqo="
+typstDeps = []
+description = "A highly customizable template for polished and professional letters"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nandac/letterloom"
+
 [letterloom."3.0.0"]
 url = "https://packages.typst.org/preview/letterloom-3.0.0.tar.gz"
 hash = "sha256-Wy99MXOeF+tpIFbNxXm2I8xHJVvfZXQKwjDZLG/riPs="
@@ -23916,6 +24763,34 @@ license = [
     "MIT",
 ]
 
+[longops."0.1.1"]
+url = "https://packages.typst.org/preview/longops-0.1.1.tar.gz"
+hash = "sha256-sMJIwvbufkQ/sQsYBlp/c6Hfx1W2Hf9Ves3STdTAeJA="
+typstDeps = [
+    "codly_1_3_0",
+    "tidy_0_4_3",
+    "zero_0_7_0",
+]
+description = "Long operations and detailed calculations.                        Opérations posées et calculs détaillés"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Akilon27/longops"
+
+[longops."0.1.0"]
+url = "https://packages.typst.org/preview/longops-0.1.0.tar.gz"
+hash = "sha256-hYnWN/nD9WvT5E2sMDSCo8KXPCfNoeAD6ZZrxVMU46k="
+typstDeps = [
+    "codly_1_3_0",
+    "tidy_0_4_3",
+    "zero_0_6_1",
+]
+description = "Long operations and detailed calculations.                        Opérations posées et calculs détaillés"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Akilon27/longops"
+
 [loom."0.1.1"]
 url = "https://packages.typst.org/preview/loom-0.1.1.tar.gz"
 hash = "sha256-VW1jJF9OtFQ01ZERhZiVETEU+Dkx7mPWy8I/OLHPhJ8="
@@ -24611,6 +25486,16 @@ license = [
 ]
 homepage = "https://github.com/senaalem/ISMIN_reports_template"
 
+[maquette."0.1.3"]
+url = "https://packages.typst.org/preview/maquette-0.1.3.tar.gz"
+hash = "sha256-clDkF011l2KyOGnuaWCi3p4cGHlZktiLkkC18XKCDJw="
+typstDeps = []
+description = "🫖 Render 3D models (PLY, STL, OBJ) as SVG or PNG images"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bernsteining/maquette"
+
 [maquette."0.1.2"]
 url = "https://packages.typst.org/preview/maquette-0.1.2.tar.gz"
 hash = "sha256-hDs+6YluhszrWul03/cZ17acDtdkrANgnPq35NyLlR4="
@@ -24816,6 +25701,28 @@ license = [
 ]
 homepage = "https://github.com/cskeeters/typst-markly"
 
+[mastermind."0.2.0"]
+url = "https://packages.typst.org/preview/mastermind-0.2.0.tar.gz"
+hash = "sha256-A8UvEh9ZCio/LI3ZUaZkLrUURLUpHq7cmLrF1w+fVSw="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw UML class diagrams"
+license = [
+    "GPL-3.0-or-later",
+]
+
+[mastermind."0.1.1"]
+url = "https://packages.typst.org/preview/mastermind-0.1.1.tar.gz"
+hash = "sha256-K62E9kKIW6Yp+QK9j5fmi7gBRwIXlDm13fTC8xgOKOA="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw UML class diagrams"
+license = [
+    "GPL-3.0-or-later",
+]
+
 [mastermind."0.1.0"]
 url = "https://packages.typst.org/preview/mastermind-0.1.0.tar.gz"
 hash = "sha256-bwhVRmcd3H0KL34hiS0l+EE89mLPYdfkVTR15W3s3Lc="
@@ -24862,6 +25769,16 @@ license = [
 ]
 homepage = "https://github.com/rojul/typst-materialize"
 
+[materially."0.1.0"]
+url = "https://packages.typst.org/preview/materially-0.1.0.tar.gz"
+hash = "sha256-QKHp7CsXquV/ovMnkBdQiBbxDlxqkn7vVKQN3SZZ1w0="
+typstDeps = []
+description = "Google Material Symbols Library"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/cskeeters/typst-materially"
+
 [matofletcher."0.1.1"]
 url = "https://packages.typst.org/preview/matofletcher-0.1.1.tar.gz"
 hash = "sha256-UUeM/e0eqinqVUiE5zgq+8RdzJSFW++POAAiun6yIXE="
@@ -25399,6 +26316,17 @@ license = [
 ]
 homepage = "https://github.com/davidculemann/typst-templates"
 
+[merman."0.2.0"]
+url = "https://packages.typst.org/preview/merman-0.2.0.tar.gz"
+hash = "sha256-kNpv39VCyAm+9F/9Vcxcx4xSkwinpLQ4IkWqEig8GHk="
+typstDeps = []
+description = "Render Mermaid diagrams as SVG"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Latias94/merman"
+
 [merman."0.1.0"]
 url = "https://packages.typst.org/preview/merman-0.1.0.tar.gz"
 hash = "sha256-NR7ElPGfLkLHlURHtNhzWkBftDSkqDtPnwiVl5fCENc="
@@ -25410,6 +26338,30 @@ license = [
 ]
 homepage = "https://github.com/Latias94/merman"
 
+[mesa."0.4.0"]
+url = "https://packages.typst.org/preview/mesa-0.4.0.tar.gz"
+hash = "sha256-k01KbZxO4yGYPIyb7lejxW95COSu131Mo/VIrWtuz6E="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw semiconductor devices and fabrication process flows from GDS layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/digiefel/mesa"
+
+[mesa."0.2.0"]
+url = "https://packages.typst.org/preview/mesa-0.2.0.tar.gz"
+hash = "sha256-3e9UNhF4RDJP9xY+zKqCSateaXAy7TjNG3KbTyxZSC8="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw semiconductor devices and fabrication process flows from GDS layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/digiefel/mesa"
+
 [mesa."0.1.0"]
 url = "https://packages.typst.org/preview/mesa-0.1.0.tar.gz"
 hash = "sha256-troki8xIzgGZBaY4pCPhtt1Chq619HPDALk+GfikMwg="
@@ -25422,6 +26374,18 @@ license = [
 ]
 homepage = "https://github.com/digiefel/mesa"
 
+[meshpad."0.1.0"]
+url = "https://packages.typst.org/preview/meshpad-0.1.0.tar.gz"
+hash = "sha256-d2Vw4qAwbO3tQcNfYbwfCl5cFDYgA6we8a6ZsJKlTyE="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Configurable grid backgrounds for printable worksheets: square, ruled and dot grids, with darker major lines every N steps, with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/meshpad"
+
 [messeji."0.3.0"]
 url = "https://packages.typst.org/preview/messeji-0.3.0.tar.gz"
 hash = "sha256-vqIQjUdm4KvrDNTr5SnWqzVwSkG/dRVvQy/0W6o0P/g="
@@ -25632,6 +26596,18 @@ license = [
 ]
 homepage = "https://github.com/mayconfmelo/min-article"
 
+[min-book."1.5.1"]
+url = "https://packages.typst.org/preview/min-book-1.5.1.tar.gz"
+hash = "sha256-pcVLj+lrouY1lML3BIppRWg5roo1H2Yz6lQngaABYFY="
+typstDeps = [
+    "min-manual_1_4_0",
+]
+description = "Simple and complete books without introducing new syntax"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayconfmelo/min-book"
+
 [min-book."1.5.0"]
 url = "https://packages.typst.org/preview/min-book-1.5.0.tar.gz"
 hash = "sha256-tVxJ0vJ3/oZWz3B6wvtQ4RVOsqYT2cHTW1uBRNqGW0o="
@@ -25804,6 +26780,19 @@ license = [
 ]
 homepage = "https://github.com/mayconfmelo/min-resume"
 
+[min-writing."0.1.0"]
+url = "https://packages.typst.org/preview/min-writing-0.1.0.tar.gz"
+hash = "sha256-f0rWq6qCreBZ13V6Qu55Zt9CHR3Ib1RVqOJ44zXxHFA="
+typstDeps = [
+    "min-manual_0_3_0",
+    "nexus-tools_0_3_0",
+]
+description = "Quick and simple general-purpose notes with extended syntax"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayconfmelo/min-writing"
+
 [minerva-report-fcfm."0.2.2"]
 url = "https://packages.typst.org/preview/minerva-report-fcfm-0.2.2.tar.gz"
 hash = "sha256-HK/jzmCXp6i6+Iy/7RfCrKPWp6J1NTb59oLi11SJmfw="
@@ -27465,6 +28454,16 @@ license = [
 ]
 homepage = "https://github.com/bulgogipedas/modern-jakarta-cv"
 
+[modern-mailmerge."0.1.0"]
+url = "https://packages.typst.org/preview/modern-mailmerge-0.1.0.tar.gz"
+hash = "sha256-DkLoPAZ4hk16MJi1/gv+mD2ED4tXnhxrKsEPElpDHGM="
+typstDeps = []
+description = "A powerful, feature-rich mail merge package. Easily generate personalized letters, certificates, address labels, badges, and envelopes from CSV data"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aurghya-0/typst-mailmerge"
+
 [modern-mla."0.1.0"]
 url = "https://packages.typst.org/preview/modern-mla-0.1.0.tar.gz"
 hash = "sha256-JGsMcYkoS8P5D/n94WPCE1vCQIhGOHbu4adZ5T0UYQ4="
@@ -29084,6 +30083,16 @@ license = [
 ]
 homepage = "https://github.com/alex289/whs-typst-templates"
 
+[modern-wku-thesis."0.1.3"]
+url = "https://packages.typst.org/preview/modern-wku-thesis-0.1.3.tar.gz"
+hash = "sha256-5MPHjMKBccFv6aChguBw7WvmwTHkSxwyZf9n+aRhx4I="
+typstDeps = []
+description = "Graduate thesis template at Wenzhou-Kean University Computer Science and Mathematics department"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/timmycheng/modern-wku-thesis"
+
 [modern-wku-thesis."0.1.2"]
 url = "https://packages.typst.org/preview/modern-wku-thesis-0.1.2.tar.gz"
 hash = "sha256-aPA8fg7i/54tDdKPe+e9Qmin8z9xjit/y+B8ar/hjyU="
@@ -29436,6 +30445,15 @@ license = [
 ]
 homepage = "https://github.com/jxpeng98/typst-coverletter"
 
+[modernpro-cv."2.1.0"]
+url = "https://packages.typst.org/preview/modernpro-cv-2.1.0.tar.gz"
+hash = "sha256-zpaYIiWH86UyNz2WuV8aaYsf5+w0XNbmohPQ5/lM4OI="
+typstDeps = []
+description = "A clean, modern CV template for academic and professional applications"
+license = [
+    "MIT",
+]
+
 [modernpro-cv."2.0.0"]
 url = "https://packages.typst.org/preview/modernpro-cv-2.0.0.tar.gz"
 hash = "sha256-1ZA1sOlbtJApd4swq4b6vARghA4YIRcyj2I3wFHZAX8="
@@ -29570,6 +30588,22 @@ license = [
 ]
 homepage = "https://github.com/Universitaet-Bremen/typst-template-slides"
 
+[molchemist."0.1.5"]
+url = "https://packages.typst.org/preview/molchemist-0.1.5.tar.gz"
+hash = "sha256-B2mZ12myWfXec14EYYmH10kS48uIYdU8h8svE/VQkPo="
+typstDeps = [
+    "alchemist_0_2_0",
+    "cetz_0_5_2",
+]
+description = "Render chemical structures from Molfile, SDF, and SMILES data"
+license = [
+    "MIT",
+    "BSD-3-Clause",
+    "Apache-2.0",
+    "LLVM-exception",
+]
+homepage = "https://github.com/rice8y/molchemist"
+
 [molchemist."0.1.4"]
 url = "https://packages.typst.org/preview/molchemist-0.1.4.tar.gz"
 hash = "sha256-bq8+Y3+t4A5mnGSlO7/suMNm71+CLM5OWXVjGB6ciA4="
@@ -29637,6 +30671,18 @@ license = [
 ]
 homepage = "https://github.com/rice8y/molchemist"
 
+[molfig."0.1.4"]
+url = "https://packages.typst.org/preview/molfig-0.1.4.tar.gz"
+hash = "sha256-15B0BSNBMmP1gUPQ9VzmTxopK9rOOK7Hgyxnh53uSYw="
+typstDeps = [
+    "maquette_0_1_3",
+]
+description = "Render molecular structures through maquette"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molfig"
+
 [molfig."0.1.3"]
 url = "https://packages.typst.org/preview/molfig-0.1.3.tar.gz"
 hash = "sha256-xnmdzWKTq5v/wbSOq9rBxkRpoRQFuaxcuSoJiZM61KU="
@@ -29711,6 +30757,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-moodular"
 
+[mosaic."0.0.1"]
+url = "https://packages.typst.org/preview/mosaic-0.0.1.tar.gz"
+hash = "sha256-wkRVjD3tJNXoUM9EdZZR5fg9hbV3Ia2GgwOPMg6e3PE="
+typstDeps = []
+description = "Build slide decks with themes, layouts, and components"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vincentarelbundock/mosaic"
+
 [mousse-notes."1.1.0"]
 url = "https://packages.typst.org/preview/mousse-notes-1.1.0.tar.gz"
 hash = "sha256-FAyLs78XRXsFYg7Zek1SZGUk66Y4Jrsd/+I7hRNnqcY="
@@ -29731,6 +30787,22 @@ license = [
 ]
 homepage = "https://github.com/dogeystamp/mousse-notes"
 
+[moustaches."0.1.0"]
+url = "https://packages.typst.org/preview/moustaches-0.1.0.tar.gz"
+hash = "sha256-I990FoJ5qQu2qqrOanmN8SibtTQXUMyAAdKOepSKeaY="
+typstDeps = [
+    "cetz_0_5_2",
+    "cetz-plot_0_1_4",
+    "codly_1_3_0",
+    "tidy_0_4_3",
+    "tiptoe_0_4_0",
+]
+description = "Statistiques françaises (tableaux et diagrammes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Akilon27/moustaches"
+
 [mrbogo-cv."1.0.5"]
 url = "https://packages.typst.org/preview/mrbogo-cv-1.0.5.tar.gz"
 hash = "sha256-i0D7aXG5KaoQYoPHFcCtN/au7P+Z7OqtdRgYE7FXoFg="
@@ -30004,6 +31076,25 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/natrix"
 
+[navigator."0.1.7"]
+url = "https://packages.typst.org/preview/navigator-0.1.7.tar.gz"
+hash = "sha256-2Wv1MMcefPTOoxjRZZsyLx5NSFzP24iY45hoRZQIoPY="
+typstDeps = [
+    "diatypst_0_9_3",
+    "mosaic_0_0_1",
+    "navigator_0_1_6",
+    "polylux_0_4_0",
+    "presentate_0_2_6",
+    "slydekit_0_1_0",
+    "touying_0_7_4",
+    "typslides_1_3_4",
+]
+description = "Navigation tools for presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-navigator"
+
 [navigator."0.1.6"]
 url = "https://packages.typst.org/preview/navigator-0.1.6.tar.gz"
 hash = "sha256-6QZ7Aluf0iVJnZlHSLxLm0/CDFLRQlxBZVIXyRNm4QY="
@@ -30447,6 +31538,16 @@ license = [
     "MIT",
 ]
 
+[nexus-tools."0.3.0"]
+url = "https://packages.typst.org/preview/nexus-tools-0.3.0.tar.gz"
+hash = "sha256-LC+4IEAfTwkBcyIjRft3ix8qKHgm/WAMAdItsziMZ2o="
+typstDeps = []
+description = "Faster and easier development using commonly used features"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayconfmelo/nexus-tools"
+
 [nexus-tools."0.2.0"]
 url = "https://packages.typst.org/preview/nexus-tools-0.2.0.tar.gz"
 hash = "sha256-8wsKzL2WIFRjUfxc8sle1BgNqJEk1c+EEo+kDd9VHgg="
@@ -31318,6 +32419,38 @@ license = [
 ]
 homepage = "https://github.com/nutthead/nutthead-ebnf.typ"
 
+[oak-grove."0.1.0"]
+url = "https://packages.typst.org/preview/oak-grove-0.1.0.tar.gz"
+hash = "sha256-3CGleUT/j7VXF2+gy/pp6wJz1uF93TnZcQB1Ks1Z3hg="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Create problem sets with support for multiple solutions, tags, links and code"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alex-touza/oak-grove"
+
+[oasis-align."0.4.1"]
+url = "https://packages.typst.org/preview/oasis-align-0.4.1.tar.gz"
+hash = "sha256-/vdGaO6cpnfN2lL5MrwgRWnGNDiHuw70IcB2v79+OSQ="
+typstDeps = []
+description = "Cleanly place content side by side with equal heights using automatic content sizing"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jdpieck/oasis-align"
+
+[oasis-align."0.4.0"]
+url = "https://packages.typst.org/preview/oasis-align-0.4.0.tar.gz"
+hash = "sha256-lVCcXXgC3QJYhOAgFoss/YARpnKxXbgE8yZhDEUDZFo="
+typstDeps = []
+description = "Cleanly place content side by side with equal heights using automatic content sizing"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jdpieck/oasis-align"
+
 [oasis-align."0.3.3"]
 url = "https://packages.typst.org/preview/oasis-align-0.3.3.tar.gz"
 hash = "sha256-i1zZnVEGn5966680C1HU8l48O7Dp3UIcliCuV21JOVY="
@@ -32158,6 +33291,17 @@ license = [
 ]
 homepage = "https://github.com/PgBiel/typst-oxifmt"
 
+[packrat."0.1.0"]
+url = "https://packages.typst.org/preview/packrat-0.1.0.tar.gz"
+hash = "sha256-bToVJQHMjdua1MAXE+eejZ3QTE2fsjjE+We84HUg2HM="
+typstDeps = []
+description = "Decode and extraction functions"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/T1mVo/packrat"
+
 [paddling-tongji-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/paddling-tongji-thesis-0.1.1.tar.gz"
 hash = "sha256-Td3duVmDepTzdrAo8nJNF1n8fsu8oTt45kNFvAkHNi8="
@@ -32514,6 +33658,18 @@ license = [
 ]
 homepage = "https://github.com/ZaninDavide/patatrac"
 
+[patstdlib."0.3.3"]
+url = "https://packages.typst.org/preview/patstdlib-0.3.3.tar.gz"
+hash = "sha256-Js72dhe1TijH8n8Mx+/0cJXn2EozyLRLpSof1AHh4bo="
+typstDeps = [
+    "algorithmic_1_0_7",
+]
+description = "Some standard pieces I find useful: fonts, subfigures, algorithms, labeled enums, etc"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/patstdlib"
+
 [patstdlib."0.3.2"]
 url = "https://packages.typst.org/preview/patstdlib-0.3.2.tar.gz"
 hash = "sha256-BtOxMjT9Mytk8PDqt4KScL3Lksf/Dhn+87uAvJ7359Y="
@@ -32597,6 +33753,18 @@ license = [
 ]
 homepage = "https://github.com/QuadnucYard/pavemat"
 
+[payqr-swiss."0.5.0"]
+url = "https://packages.typst.org/preview/payqr-swiss-0.5.0.tar.gz"
+hash = "sha256-Qf2EBpJkmxob7HMPTSDkHT4O3soxFVUTxjWf+BxcwIU="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "A Swiss QR bill generator for Typst"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
+
 [payqr-swiss."0.4.1"]
 url = "https://packages.typst.org/preview/payqr-swiss-0.4.1.tar.gz"
 hash = "sha256-eTih4Yh88VfUvnfDRj3OTspaoD68/iSES9gUITHNLMY="
@@ -32717,6 +33885,16 @@ license = [
 ]
 homepage = "https://github.com/thatfloflo/typst-pc-letter"
 
+[pdf-decorating."0.1.1"]
+url = "https://packages.typst.org/preview/pdf-decorating-0.1.1.tar.gz"
+hash = "sha256-EFKVRlRHLkHbvT+fcRTqQtVyzBQ7Q3wISsLf1ni8Rrs="
+typstDeps = []
+description = "PDF Web UI Library: CommonMark, GiHub Markup"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/hackyardo/pdf-decorating"
+
 [pdf-decorating."0.1.0"]
 url = "https://packages.typst.org/preview/pdf-decorating-0.1.0.tar.gz"
 hash = "sha256-rvNMygnv9VLd4oOAs+FYnBG539GMkK8Zu4k8h7CzfkM="
@@ -33195,6 +34373,19 @@ license = [
 ]
 homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
 
+[phonokit."0.5.13"]
+url = "https://packages.typst.org/preview/phonokit-0.5.13.tar.gz"
+hash = "sha256-13CArOdlQd4AsYryatVXAPicOzaO5dCVtDyLWcyJF8A="
+typstDeps = [
+    "cetz_0_5_2",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
 [phonokit."0.5.12"]
 url = "https://packages.typst.org/preview/phonokit-0.5.12.tar.gz"
 hash = "sha256-ISt6wnql7vm/9reI/nphaB4ZtfthhczAIQKsGijfHGU="
@@ -34008,6 +35199,40 @@ license = [
 ]
 homepage = "https://github.com/GiggleLiu/pixel-family"
 
+[pku-thesis-pass."0.3.1"]
+url = "https://packages.typst.org/preview/pku-thesis-pass-0.3.1.tar.gz"
+hash = "sha256-VqcNJuhRd5diZxNz/Jm9FLRbjDZsgyynGvAfsUowxvU="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_3",
+    "itemize_0_2_0",
+    "wordometer_0_1_5",
+]
+description = "北京大学学位论文模板（Peking University Thesis Template）"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chuxinyuan/pku-thesis-pass"
+
+[pku-thesis-pass."0.3.0"]
+url = "https://packages.typst.org/preview/pku-thesis-pass-0.3.0.tar.gz"
+hash = "sha256-AMVSfzx1v1R+q5swvT+oqGYz6ZIv85E8Pdr8ByqQsBw="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_3",
+    "itemize_0_2_0",
+    "wordometer_0_1_5",
+]
+description = "北京大学学位论文模板（Peking University Thesis Template）"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chuxinyuan/pku-thesis-pass"
+
 [pku-thesis-pass."0.2.0"]
 url = "https://packages.typst.org/preview/pku-thesis-pass-0.2.0.tar.gz"
 hash = "sha256-c1l0PjoHmCRrIhORYWZwuZkKpipSBYJfqUocDLpGH34="
@@ -34150,6 +35375,16 @@ license = [
 ]
 homepage = "https://github.com/sghng/pmetrika"
 
+[pointless-size."0.1.3"]
+url = "https://packages.typst.org/preview/pointless-size-0.1.3.tar.gz"
+hash = "sha256-eNzAXR6H6cBIa9ue89Z9f3Ve2a/yBPMq6YX1Ivm25/Q="
+typstDeps = []
+description = "中文字号的号数制及字体度量单位 Chinese size system (hào-system) and type-related measurements units"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/YDX-2147483647/typst-pointless-size"
+
 [pointless-size."0.1.2"]
 url = "https://packages.typst.org/preview/pointless-size-0.1.2.tar.gz"
 hash = "sha256-4ONS8ENcA0agL+32H+SlKOHdpXpbmy25TdugHaVNGCU="
@@ -34278,6 +35513,19 @@ license = [
     "MIT",
 ]
 
+[polycv."0.1.1"]
+url = "https://packages.typst.org/preview/polycv-0.1.1.tar.gz"
+hash = "sha256-r8MFS77jR9GYUT5OwmcEnFpThSXhJNWY3QMP9Rf3jxI="
+typstDeps = [
+    "fontawesome_0_6_2",
+    "jsonschemeyst_0_0_1",
+]
+description = "A data-driven, not-a-boring CV and cover-letter template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bbinet/polycv"
+
 [polylux."0.4.0"]
 url = "https://packages.typst.org/preview/polylux-0.4.0.tar.gz"
 hash = "sha256-bhceuU/TCLHCItOw0EPWUIm/fraa4YzVZxbgvIlqYtk="
@@ -34391,6 +35639,18 @@ license = [
     "MIT",
 ]
 
+[prefigure."0.1.0"]
+url = "https://packages.typst.org/preview/prefigure-0.1.0.tar.gz"
+hash = "sha256-yPAInPbzbPnf5gO6SAu68++oyHLlyiLrfiGyhcuYB8k="
+typstDeps = [
+    "xmlit_0_1_3",
+]
+description = "Author and render PreFigure mathematical diagrams"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/davidaustinm/prefigure"
+
 [preprintx."0.1.0"]
 url = "https://packages.typst.org/preview/preprintx-0.1.0.tar.gz"
 hash = "sha256-BiNhERcjuSbBkT53vlGAaBEfdMo/u0shTLRQMfgoyPw="
@@ -34574,6 +35834,36 @@ license = [
 ]
 homepage = "https://github.com/miawinter98/hdm-thesis"
 
+[primaviz."0.10.0"]
+url = "https://packages.typst.org/preview/primaviz-0.10.0.tar.gz"
+hash = "sha256-vaOFqXinnvPbiYtFC6tw1pwlTUzgTqub4YXXTIO4IlE="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
+[primaviz."0.9.1"]
+url = "https://packages.typst.org/preview/primaviz-0.9.1.tar.gz"
+hash = "sha256-hP8rq/GVMXjgcgChvHdU7pcV2koE3RfnHjpQV28xgjU="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
+[primaviz."0.9.0"]
+url = "https://packages.typst.org/preview/primaviz-0.9.0.tar.gz"
+hash = "sha256-g1Vq3IEHkRdaLiN76f9UH6en45S/P5/zwQ9Uguz0XP8="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
 [primaviz."0.8.0"]
 url = "https://packages.typst.org/preview/primaviz-0.8.0.tar.gz"
 hash = "sha256-W4EDa/SL/UB/fGYhfWSpzwGzwZ6T8kLhyyN9xNJqghE="
@@ -34656,6 +35946,16 @@ license = [
 ]
 homepage = "https://github.com/Entze/prinzipien"
 
+[prismath."0.2.0"]
+url = "https://packages.typst.org/preview/prismath-0.2.0.tar.gz"
+hash = "sha256-N9Hwyu9WSFrfPCCaHYCVUdTtnvkZEb7JaE3Pv21w8fM="
+typstDeps = []
+description = "A mathematical brackets colorizer"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3w36zj6/typst-prismath"
+
 [prismath."0.1.0"]
 url = "https://packages.typst.org/preview/prismath-0.1.0.tar.gz"
 hash = "sha256-O7PaP1OUcba6j5MBMOmggdPAQDsQkJT5O8RgjP6qfjs="
@@ -34698,6 +35998,18 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[probabilitree."0.1.3"]
+url = "https://packages.typst.org/preview/probabilitree-0.1.3.tar.gz"
+hash = "sha256-s4ULzdJBoSeEUh9hun4q4+peY7w9sEwDk6f3Yn1/3BU="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw n-ary probability trees on top of cetz"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mmaunier/probabilitree"
+
 [problemst."0.1.2"]
 url = "https://packages.typst.org/preview/problemst-0.1.2.tar.gz"
 hash = "sha256-fWEd1e0+03XhbR/KSnCVpHfdzXE3MCNxQBThbijLbY0="
@@ -35888,6 +37200,26 @@ license = [
 ]
 homepage = "https://github.com/yusancky/railynx"
 
+[ratchet."0.0.4"]
+url = "https://packages.typst.org/preview/ratchet-0.0.4.tar.gz"
+hash = "sha256-68bRAbr+4vKS12zVEfnXRMtTswhP2an+uAuDRX8Ql5A="
+typstDeps = []
+description = "Improved numbering for figures, tables, equations, and custom figure kinds"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/An-314/ratchet"
+
+[ratchet."0.0.3"]
+url = "https://packages.typst.org/preview/ratchet-0.0.3.tar.gz"
+hash = "sha256-hPpT3IY4LbK3CUz2CZM6T0ae57dsemjq38+qPmXFMrQ="
+typstDeps = []
+description = "ratchet is a package for improved figure/table/equation/math.equation/custom-kind numbering"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/An-314/ratchet"
+
 [ratchet."0.0.1"]
 url = "https://packages.typst.org/preview/ratchet-0.0.1.tar.gz"
 hash = "sha256-c94QjS+FsGIFDtoBX1ov08S6uKj03W6YbxkzpMSAgBA="
@@ -36046,6 +37378,26 @@ license = [
 ]
 homepage = "https://github.com/sjfhsjfh/typst-relescope"
 
+[remetente."0.2.0"]
+url = "https://packages.typst.org/preview/remetente-0.2.0.tar.gz"
+hash = "sha256-jf+FCH2o7qb8sb9njUkIeh8TOX1fs+A6mCaAq0I8hCg="
+typstDeps = []
+description = "A professional letter template with a colored header band"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/remetente"
+
+[remetente."0.1.0"]
+url = "https://packages.typst.org/preview/remetente-0.1.0.tar.gz"
+hash = "sha256-t+RqK5PXQj6iUTVcYKEIyheTEvJ5h9wdz+IuHNYqKvk="
+typstDeps = []
+description = "A professional letter template with a colored header band"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/remetente"
+
 [rendercv."0.3.0"]
 url = "https://packages.typst.org/preview/rendercv-0.3.0.tar.gz"
 hash = "sha256-t9dhxjsBEZ5tZLwbvel4NNzZSE4MRAraZ/xjc5ZzO+s="
@@ -36154,6 +37506,16 @@ license = [
 ]
 homepage = "https://github.com/fky2015/resume-ng-typst"
 
+[resume-ofa."0.1.0"]
+url = "https://packages.typst.org/preview/resume-ofa-0.1.0.tar.gz"
+hash = "sha256-tw+esguYtapUGWxcW+ql0tLjbT8gCsvbyT8xfH0UhGw="
+typstDeps = []
+description = "Create concise, configurable curriculum vitae"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aldrick-t/typst-resume-ofa"
+
 [retrofit."0.2.0"]
 url = "https://packages.typst.org/preview/retrofit-0.2.0.tar.gz"
 hash = "sha256-CFJM0ijykzXE5tYv1KYMhJHmkkzVLv/ubXepqqBSxCU="
@@ -36400,6 +37762,19 @@ license = [
 ]
 homepage = "https://github.com/solstice23/typst-ribbony"
 
+[ribon."0.1.0"]
+url = "https://packages.typst.org/preview/ribon-0.1.0.tar.gz"
+hash = "sha256-cqQP1lwB8r13fY+bZQsDpZ+gs+kQUSY/6SJ94BiP198="
+typstDeps = [
+    "codly_1_3_0",
+    "mantys_1_0_2",
+]
+description = "RNA secondary-structure visualization and analysis"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/rice8y/ribon"
+
 [rich-counters."0.2.2"]
 url = "https://packages.typst.org/preview/rich-counters-0.2.2.tar.gz"
 hash = "sha256-anNF+VisQ0RKJn1M1/5wP/AlgQsmw2ifJk9jQ5Tj1MY="
@@ -36496,6 +37871,16 @@ license = [
 ]
 homepage = "https://github.com/hemisemidemipresent/riichinator"
 
+[rirekisho-ofa."0.1.0"]
+url = "https://packages.typst.org/preview/rirekisho-ofa-0.1.0.tar.gz"
+hash = "sha256-rsioOysrRzmgIcXHGc+cVi8RmvdXnY6MFmepm3pyKMA="
+typstDeps = []
+description = "Japanese rirekisho for role-focused job applications"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aldrick-t/typst-rirekisho-ofa"
+
 [rivet."0.3.1"]
 url = "https://packages.typst.org/preview/rivet-0.3.1.tar.gz"
 hash = "sha256-T6vtAJ0SJnUQRikncfLW1tc2X0tHVRjFp+YFmLNym+E="
@@ -37005,6 +38390,16 @@ license = [
     "MIT",
 ]
 
+[sanity."0.1.0"]
+url = "https://packages.typst.org/preview/sanity-0.1.0.tar.gz"
+hash = "sha256-DZN7nuBbDkOV3CGuqN/7CVmMU/obTIroaEMcFGI+77Q="
+typstDeps = []
+description = "Find unreferenced figures, uncited sources and lost labels"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/techgustavo/sanity"
+
 [sano-presentation-template."1.0.0"]
 url = "https://packages.typst.org/preview/sano-presentation-template-1.0.0.tar.gz"
 hash = "sha256-RJGql4AhJal3CzuJi1Jgh19+wIIy2WM98xZjkAE2TKA="
@@ -37542,6 +38937,30 @@ license = [
 ]
 homepage = "https://github.com/bernsteining/scoryst"
 
+[scrawl."0.1.0"]
+url = "https://packages.typst.org/preview/scrawl-0.1.0.tar.gz"
+hash = "sha256-lVXueXXD7Pc4uBJX9GA3E2YTdccNFPtWlHLByDFx6Mg="
+typstDeps = []
+description = "Draw hand-sketched shapes with no plugin and no dependency"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/scrawl"
+
+[scribbling-hm."0.1.10"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.10.tar.gz"
+hash = "sha256-6LqRFWQfec0/WpxCAeYICi+aGB+6ljQT6lvxrYfoWZs="
+typstDeps = [
+    "datify_1_3_0",
+    "glossarium_0_5_10",
+    "zebraw_0_6_3",
+]
+description = "Unofficial thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
 [scribbling-hm."0.1.9"]
 url = "https://packages.typst.org/preview/scribbling-hm-0.1.9.tar.gz"
 hash = "sha256-sp6RZGCZZ8i/qZJgLl/j+Q069yZPZ9UD60jfyJ75/cQ="
@@ -37699,6 +39118,20 @@ license = [
 ]
 homepage = "https://github.com/lentilus/typst-scribe"
 
+[scripst."1.1.2"]
+url = "https://packages.typst.org/preview/scripst-1.1.2.tar.gz"
+hash = "sha256-U/55C3aYfPbrnxNC3c4sYf2bk8jk8yFqaVXc7hZBc4U="
+typstDeps = [
+    "physica_0_9_8",
+    "ratchet_0_0_4",
+    "tablem_0_3_0",
+]
+description = "Scripst - A versatile scripting template for polished articles, reports, and books. 🚀"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/An-314/scripst"
+
 [scripst."1.1.1"]
 url = "https://packages.typst.org/preview/scripst-1.1.1.tar.gz"
 hash = "sha256-N9u+c35SB4NJjczmPQ1OZuCiBXkpXuDuDj/FyS0+WiU="
@@ -38503,6 +39936,16 @@ license = [
 ]
 homepage = "https://github.com/QzxTaqtaq/shit-typst-template"
 
+[shokumu-keirekisho-ofa."0.1.0"]
+url = "https://packages.typst.org/preview/shokumu-keirekisho-ofa-0.1.0.tar.gz"
+hash = "sha256-Zqt8aK3D9AIH2n5nsr5m5UGlCV28/d14BD5guPMdFtg="
+typstDeps = []
+description = "Japanese career history for role-focused applications"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aldrick-t/typst-shokumu-keirekisho-ofa"
+
 [showman."0.1.2"]
 url = "https://packages.typst.org/preview/showman-0.1.2.tar.gz"
 hash = "sha256-3Ueq4axPi/YUoqI9yUUfiz7MXBQhxr1Vm+h6s7v0UoM="
@@ -39385,6 +40828,18 @@ license = [
 ]
 homepage = "https://github.com/Easecond/nwu-academic-year-paper"
 
+[simple-plot."1.1.0"]
+url = "https://packages.typst.org/preview/simple-plot-1.1.0.tar.gz"
+hash = "sha256-N+JCurbL2LU9p7FzmEVPoxvQkSp/WvGBBsUQVPfo660="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Simple, pgfplots-like function plotting for math and science"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-simple-plot"
+
 [simple-plot."1.0.0"]
 url = "https://packages.typst.org/preview/simple-plot-1.0.0.tar.gz"
 hash = "sha256-NixWVWCwUxjlTkZZISogVeKuPqOTLqV1AgY2EIajwbs="
@@ -39864,6 +41319,48 @@ license = [
 ]
 homepage = "https://github.com/Lukinhasram/slr8"
 
+[slydekit."0.3.0"]
+url = "https://packages.typst.org/preview/slydekit-0.3.0.tar.gz"
+hash = "sha256-jfr/wkT4G2AxYepBvx8s+kprIxs4jswhPhkVeR0v7ME="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "showybox_2_0_4",
+]
+description = "A package to easily create presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/slydekit"
+
+[slydekit."0.2.0"]
+url = "https://packages.typst.org/preview/slydekit-0.2.0.tar.gz"
+hash = "sha256-OtlULiYYN7VpS4SeMZVt5k9MkU1oOCvrQELJ7ZDzsEg="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "showybox_2_0_4",
+]
+description = "A package to easily create presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/slydekit"
+
+[slydekit."0.1.0"]
+url = "https://packages.typst.org/preview/slydekit-0.1.0.tar.gz"
+hash = "sha256-vWwgg+3KYApZl6Sj9xbTUQjyfvovub1i56dI2AwZWtc="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "showybox_2_0_4",
+]
+description = "A package to easily create presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/slydekit"
+
 [slydst."0.1.5"]
 url = "https://packages.typst.org/preview/slydst-0.1.5.tar.gz"
 hash = "sha256-koBCXklTJgihnbiIquI0/Gy4qK2oOFHT/bA8vMNnLj0="
@@ -40273,6 +41770,18 @@ license = [
 ]
 homepage = "https://codeberg.org/th1j5/typst-sos-ugent-style"
 
+[sourcecraft."0.1.0"]
+url = "https://packages.typst.org/preview/sourcecraft-0.1.0.tar.gz"
+hash = "sha256-4eJU0JGif9o6vjS8HBJidFVdnuj0QgT9DUY38tFDj+c="
+typstDeps = [
+    "cetz_0_5_0",
+]
+description = "UML Class Diagrams for Typst, built on CeTZ. Supports Java and Csharp syntax with pluggable grammars"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typst-things/sourcecraft"
+
 [sourcerer."0.2.1"]
 url = "https://packages.typst.org/preview/sourcerer-0.2.1.tar.gz"
 hash = "sha256-WrNizB+4ZYOoIOlJxiuzaWqaI7htDzuGjJ5ZsmfxiAA="
@@ -40592,6 +42101,20 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-stack-pointer"
 
+[stacked."0.1.0"]
+url = "https://packages.typst.org/preview/stacked-0.1.0.tar.gz"
+hash = "sha256-ZuDpFBxVGt7khgWVogMJiWYe4z8oiR/2mQFkwf8mDIs="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "tidy_0_4_3",
+]
+description = "Stacked cubes and dices"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Akilon27/stacked"
+
 [stagehand."0.1.0"]
 url = "https://packages.typst.org/preview/stagehand-0.1.0.tar.gz"
 hash = "sha256-gKT0JP+yAYFaBmt8b5wfAjQ0gyQB0NbCmXAcz3Yn+UQ="
@@ -41117,6 +42640,17 @@ license = [
 ]
 homepage = "https://github.com/loicfontaine/mse-master-thesis-typst"
 
+[structured-uib."0.2.0"]
+url = "https://packages.typst.org/preview/structured-uib-0.2.0.tar.gz"
+hash = "sha256-D/yaCizJHiBXpG4OQZe6qxcVZPCGi4/Lo9GLu/oCaYg="
+typstDeps = []
+description = "Lab report template for the course PHYS114 at the University of Bergen"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/AugustinWinther/structured-uib"
+
 [structured-uib."0.1.0"]
 url = "https://packages.typst.org/preview/structured-uib-0.1.0.tar.gz"
 hash = "sha256-7grAe2JRSNF4FWqhvGcJ8eFEbIO8TYO+cqCEYncLl2E="
@@ -41174,6 +42708,16 @@ license = [
 ]
 homepage = "https://github.com/WannesMalfait/vub-huisstijl-typst/"
 
+[suboutline."0.3.1"]
+url = "https://packages.typst.org/preview/suboutline-0.3.1.tar.gz"
+hash = "sha256-tgTsYnlTTFyjiWIlgYy8XiDGal4bpjQE/lERkwf1a34="
+typstDeps = []
+description = "An outline function just for one section and nothing else"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/sdiebolt/suboutline"
+
 [suboutline."0.3.0"]
 url = "https://packages.typst.org/preview/suboutline-0.3.0.tar.gz"
 hash = "sha256-k3sheGkdYqFHM5MPuZ4mo8DxDBKyCpafrTfvPZRz44M="
@@ -41261,6 +42805,16 @@ license = [
 ]
 homepage = "https://github.com/tingerrr/subpar"
 
+[sudo-docs."0.1.0"]
+url = "https://packages.typst.org/preview/sudo-docs-0.1.0.tar.gz"
+hash = "sha256-DQeW78JH01ERod+QZqNpEMol+EEXlrcSTCQnyR50G2c="
+typstDeps = []
+description = "A minimalist, code-centric template for Computer Science students"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/G0ldenPin/sudodocs"
+
 [sudokyst."0.1.0"]
 url = "https://packages.typst.org/preview/sudokyst-0.1.0.tar.gz"
 hash = "sha256-e1rVVTC+k+Jat14oJdCEVSIgtkInU5RWU/198Bnmr3s="
@@ -41447,6 +43001,18 @@ license = [
 ]
 homepage = "https://codeberg.org/alxsim/superb-pci"
 
+[supercharged-dhbw."3.5.0"]
+url = "https://packages.typst.org/preview/supercharged-dhbw-3.5.0.tar.gz"
+hash = "sha256-klBFbRB5lP3srVwSZmdFLZ8awLcp3/nbN6wkL7x1Gpc="
+typstDeps = [
+    "codelst_2_0_2",
+]
+description = "Unofficial Template for DHBW"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DannySeidel/typst-dhbw-template"
+
 [supercharged-dhbw."3.4.1"]
 url = "https://packages.typst.org/preview/supercharged-dhbw-3.4.1.tar.gz"
 hash = "sha256-Ft8gaJeJrRRmycdAB5S6a7M5/G1mU0E7Zq7zZgGMpAo="
@@ -42450,6 +44016,16 @@ license = [
     "MIT-0",
 ]
 
+[taskize."0.2.9"]
+url = "https://packages.typst.org/preview/taskize-0.2.9.tar.gz"
+hash = "sha256-iBwYxBsiiOG8rPKUco6aJTbLI9yNvKgGaeyAAbTSnCA="
+typstDeps = []
+description = "Horizontal and vertical columned lists for exercises and tasks, similar to LaTeX's tasks package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-taskize"
+
 [taskize."0.2.8"]
 url = "https://packages.typst.org/preview/taskize-0.2.8.tar.gz"
 hash = "sha256-yM/CiMokvSNTMtTNZVy1BQVIdj8sq1og36k4gX7SBRQ="
@@ -42702,6 +44278,18 @@ license = [
 ]
 homepage = "https://github.com/tshort/tblr"
 
+[tcdm."0.0.4"]
+url = "https://packages.typst.org/preview/tcdm-0.0.4.tar.gz"
+hash = "sha256-5Jo/j+q4J/Sv/G+xkWMOcPbiWgDtCoR/SmrhVW+H9gM="
+typstDeps = [
+    "cmarker_0_1_10",
+]
+description = "HTML generator for best-of lists, especially Best of Typst (TCDM"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/YDX-2147483647/best-of-typst"
+
 [tcdm."0.0.3"]
 url = "https://packages.typst.org/preview/tcdm-0.0.3.tar.gz"
 hash = "sha256-s0um1oXydl9zKaJKOEqvNiDYQ/rliHG00sqK93Dnr4g="
@@ -42940,6 +44528,18 @@ license = [
 ]
 homepage = "https://gitlab.com/SolidTux/teig"
 
+[telepresentation."0.1.0"]
+url = "https://packages.typst.org/preview/telepresentation-0.1.0.tar.gz"
+hash = "sha256-pnVnmlzEd6h1eWa45AIBgxfBYl+siirkdZ12e5CG6LE="
+typstDeps = [
+    "touying_0_7_3",
+]
+description = "Télécom Paris themed Touying presentation template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ameneceur/tp_slides_template"
+
 [telereport."0.1.0"]
 url = "https://packages.typst.org/preview/telereport-0.1.0.tar.gz"
 hash = "sha256-dVi4ByiMQ2CKIugdYB1jrtaTxOI2cf9l7VuCb7yAqi0="
@@ -43379,6 +44979,46 @@ license = [
 ]
 homepage = "https://github.com/Danila-Bain/typst-theorems"
 
+[theoframe."0.3.7"]
+url = "https://packages.typst.org/preview/theoframe-0.3.7.tar.gz"
+hash = "sha256-eVeUcv0f3zBXs17RIV2GSrAIGfIWCUkVvm7/v00+MGs="
+typstDeps = []
+description = "A theorem environment package developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/typst-theoframe"
+
+[theoframe."0.3.6"]
+url = "https://packages.typst.org/preview/theoframe-0.3.6.tar.gz"
+hash = "sha256-SlTJvilrE34vqGBqK9TRt+RMNmh+gGgocWyk+0qNQLI="
+typstDeps = []
+description = "A theorem environment package developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/typst-theoframe"
+
+[theoframe."0.3.5"]
+url = "https://packages.typst.org/preview/theoframe-0.3.5.tar.gz"
+hash = "sha256-igOv6tjVOOAFLzxjbepV5Gdfj8T9ZazKb1HwHQpqaz0="
+typstDeps = []
+description = "A theorem environment package developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/typst-theoframe"
+
+[theoframe."0.3.0"]
+url = "https://packages.typst.org/preview/theoframe-0.3.0.tar.gz"
+hash = "sha256-/RYmcePFoDcV/k8f8p0E42BjMWQXnFzTFvOUb6D+BM8="
+typstDeps = []
+description = "A theorem environment package developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/typst-theoframe"
+
 [theoframe."0.2.0"]
 url = "https://packages.typst.org/preview/theoframe-0.2.0.tar.gz"
 hash = "sha256-/RXGTDLtwFS+/kMoUUNIAWkkz8b+7/UByhhnd7jPvNk="
@@ -44115,6 +45755,16 @@ license = [
 ]
 homepage = "https://github.com/bastienvoirin/tierpist"
 
+[timble."1.3.0"]
+url = "https://packages.typst.org/preview/timble-1.3.0.tar.gz"
+hash = "sha256-TFouSrj/zdmpIO/MVStBks9qQRPirmkrO/AigAqsn6s="
+typstDeps = []
+description = "Draw and style precise time tables with ease"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/timble"
+
 [timble."1.2.1"]
 url = "https://packages.typst.org/preview/timble-1.2.1.tar.gz"
 hash = "sha256-JtupUQnvkwJ8ls6xWHCE7EjnPtscsW2WT+aA4ppH85E="
@@ -46051,6 +47701,19 @@ license = [
 ]
 homepage = "https://github.com/leichaol/touying-simpl-swufe"
 
+[touying-simpres."0.2.0"]
+url = "https://packages.typst.org/preview/touying-simpres-0.2.0.tar.gz"
+hash = "sha256-BxnpSmto5fK7q6Z9QBxajbMq+dVS+UQFC8KcUXlVcds="
+typstDeps = [
+    "cetz_0_5_2",
+    "touying_0_7_4",
+]
+description = "Presentation template for education and business"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/thy0s/touying-simpres"
+
 [touying-simpres."0.1.0"]
 url = "https://packages.typst.org/preview/touying-simpres-0.1.0.tar.gz"
 hash = "sha256-7qM/g5d1/4i3gJ8oU8A5PMyu4+e5Nsk+DgyaA5y6xOM="
@@ -46337,6 +48000,16 @@ license = [
 ]
 homepage = "https://github.com/coli-saar/tracl"
 
+[transl."0.2.1"]
+url = "https://packages.typst.org/preview/transl-0.2.1.tar.gz"
+hash = "sha256-7zMY3A8QncLVyinMvPO+uk5j0rw1t7NU6mKBQpMpBuA="
+typstDeps = []
+description = "Easy and simple translations for words and expressions, with support for localization"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayconfmelo/transl"
+
 [transl."0.2.0"]
 url = "https://packages.typst.org/preview/transl-0.2.0.tar.gz"
 hash = "sha256-kvRaIz+ZQnpoEOd5lKuvmgoACTiHY1eOHtSkrLQfWDA="
@@ -47332,6 +49005,56 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-dsa"
 
+[typed-physics."0.1.1"]
+url = "https://packages.typst.org/preview/typed-physics-0.1.1.tar.gz"
+hash = "sha256-UmOKpRLrRd5KnaflE2c0YNJNpFCTP6LF4naKAJ54AtE="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declare mechanics and DC circuit systems and derive consistent physics diagrams and mechanics solutions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-physics"
+
+[typed-physics."0.1.0"]
+url = "https://packages.typst.org/preview/typed-physics-0.1.0.tar.gz"
+hash = "sha256-ReLYl549BMpoTvMSezAUczSI63qHvEX5mKS+m/ZyF7g="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declare mechanics and DC circuit systems and derive consistent physics diagrams and mechanics solutions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-physics"
+
+[typed-scores."0.5.0"]
+url = "https://packages.typst.org/preview/typed-scores-0.5.0.tar.gz"
+hash = "sha256-1kwqFCXEspJKs1+GNocTopijy7Q8zB0bu/mciNGgd2o="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Engrave western music notation from compact note text, powered by a Rust parser and Bravura glyphs"
+license = [
+    "MIT",
+    "OFL-1.1",
+]
+homepage = "https://github.com/GeronimoCastano/typed-scores"
+
+[typed-scores."0.4.0"]
+url = "https://packages.typst.org/preview/typed-scores-0.4.0.tar.gz"
+hash = "sha256-XWmkswIIRUvn5uLea7xRCwQQFuUoO65wL4YOMXilD+0="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Engrave western music notation from compact note text, powered by a Rust parser and Bravura glyphs"
+license = [
+    "MIT",
+    "OFL-1.1",
+]
+homepage = "https://github.com/GeronimoCastano/typed-scores"
+
 [typed-scores."0.3.0"]
 url = "https://packages.typst.org/preview/typed-scores-0.3.0.tar.gz"
 hash = "sha256-6QADL3Cdt+5P1dFQzzaGVaiYn99mjZ0bDXFXXa7ziPs="
@@ -47371,6 +49094,19 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-scores"
 
+[typed-smiles."0.11.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.11.0.tar.gz"
+hash = "sha256-XfDl/AwLhyw0iWG5MntzPpUql/Kir0HGXqOI/BXZlos="
+typstDeps = [
+    "cetz_0_5_2",
+    "chemformula_0_1_3",
+]
+description = "Render SMILES strings as molecular diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-smiles"
+
 [typed-smiles."0.10.0"]
 url = "https://packages.typst.org/preview/typed-smiles-0.10.0.tar.gz"
 hash = "sha256-0Md6sYgKjNgORhrbelYoEAOZWwDvi2eIl8L9Q35PO8g="
@@ -47586,6 +49322,16 @@ license = [
 ]
 homepage = "https://github.com/C4illin/typewind"
 
+[typhoon."0.2.0"]
+url = "https://packages.typst.org/preview/typhoon-0.2.0.tar.gz"
+hash = "sha256-1k/7jBEAjKJK1EAU4ZTY8nhzQHaIoQtDah1Vyxhji+o="
+typstDeps = []
+description = "TailwindCSS for HTML exports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wensimehrp/tailwindcss-typst"
+
 [typhoon."0.1.2"]
 url = "https://packages.typst.org/preview/typhoon-0.1.2.tar.gz"
 hash = "sha256-rahgNOjqKXdDHJKuuLfBoIET7QiF9aK0pU6MzIQAu4Y="
@@ -47636,6 +49382,48 @@ license = [
 ]
 homepage = "https://github.com/rice8y/typixel"
 
+[typograph."0.2.1"]
+url = "https://packages.typst.org/preview/typograph-0.2.1.tar.gz"
+hash = "sha256-uCFF36F8hOBciTs4Sns+RTLywBPibulHP7vmCEVDxeU="
+typstDeps = []
+description = "Draw unopinionated diagrams: nodes, edges, curves, ports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BenCichos/typograph"
+
+[typograph."0.2.0"]
+url = "https://packages.typst.org/preview/typograph-0.2.0.tar.gz"
+hash = "sha256-J7FmZozfCnIibqZV4YlYY2Q/3fiVj62IPYcUo//ziBw="
+typstDeps = []
+description = "Draw unopinionated diagrams: nodes, edges, curves, ports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BenCichos/typograph"
+
+[typograph."0.1.0"]
+url = "https://packages.typst.org/preview/typograph-0.1.0.tar.gz"
+hash = "sha256-RJv4IYYeEvco3e7JmvgK7HbZ5vdvV9kBhK6JxNsHf+o="
+typstDeps = []
+description = "Draw unopinionated diagrams: nodes, edges, curves, ports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BenCichos/typograph"
+
+[typograph-zx."0.1.0"]
+url = "https://packages.typst.org/preview/typograph-zx-0.1.0.tar.gz"
+hash = "sha256-Jin53BG8ytq4IHWnsUlOslHauDxfUffOCgaaUxjgUEk="
+typstDeps = [
+    "typograph_0_1_0",
+]
+description = "Add ZX-calculus and continuous-variable ZX-calculus notation to typograph"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BenCichos/typograph-zx"
+
 [typographic-resume."0.2.0"]
 url = "https://packages.typst.org/preview/typographic-resume-0.2.0.tar.gz"
 hash = "sha256-T7ihhyNdlyXEDeihjugz+q7R2JVCEe0BxqISImDSMrY="
@@ -47947,6 +49735,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-atomic"
 
+[typsium-ghs."0.1.2"]
+url = "https://packages.typst.org/preview/typsium-ghs-0.1.2.tar.gz"
+hash = "sha256-ch2gEIXtOtR63y2NFKnAx8qEYO5ZSz0v/dl8eiSbQ7w="
+typstDeps = []
+description = "Display and format Hazard & Precautionary statements and GHS pictograms"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/typsium-ghs"
+
 [typsium-ghs."0.1.1"]
 url = "https://packages.typst.org/preview/typsium-ghs-0.1.1.tar.gz"
 hash = "sha256-P87Rqy0yj7+QIisDxWqY7PagKC8/stWfspl7IOe4xZg="
@@ -47967,6 +49765,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-ghs"
 
+[typsium-iso-7010."0.1.2"]
+url = "https://packages.typst.org/preview/typsium-iso-7010-0.1.2.tar.gz"
+hash = "sha256-8sDI0hqS0idNiWJTsSzS1Ukqo2uH1bPdyY3dO7sjRiA="
+typstDeps = []
+description = "Display Warning signs, Fire signs, Emergency signs, Mandatory signs, Prohibited signs following the ISO 7010 standard"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/typsium-iso-7010"
+
 [typsium-iso-7010."0.1.1"]
 url = "https://packages.typst.org/preview/typsium-iso-7010-0.1.1.tar.gz"
 hash = "sha256-YOsEuq72TmziEZ+cPrnZsh6XN42dyy/KuTELy7gITWU="
@@ -48117,6 +49925,16 @@ license = [
 ]
 homepage = "https://github.com/jrossi/typst-wasm-sqlite"
 
+[typsy."0.2.5"]
+url = "https://packages.typst.org/preview/typsy-0.2.5.tar.gz"
+hash = "sha256-tFglzByBAmS1HmQ56Nfy/Pw7kU37XCpw8zcMQoAAICU="
+typstDeps = []
+description = "Classes/structs, pattern matching, safe counters... and more! Your one-stop library for programming tools not already in core Typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/typsy"
+
 [typsy."0.2.4"]
 url = "https://packages.typst.org/preview/typsy-0.2.4.tar.gz"
 hash = "sha256-FDaS0m0h6BpArRr3EM5WSz+Ixfkjru83k/deKxha8mg="
@@ -48303,6 +50121,26 @@ license = [
 ]
 homepage = "https://github.com/angelonazzaro/typxidian"
 
+[u3tudo."0.2.0"]
+url = "https://packages.typst.org/preview/u3tudo-0.2.0.tar.gz"
+hash = "sha256-zsxM9Z2i7TJSGYylBIEB0c8EFqLQ0P63zL7FWgbvYvE="
+typstDeps = []
+description = "PhD theses at TU Dortmund University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jannisspeer/u3tudo"
+
+[u3tudo."0.1.0"]
+url = "https://packages.typst.org/preview/u3tudo-0.1.0.tar.gz"
+hash = "sha256-HbzSUGDdiRaKztFnorl13NfsPIV2Efl8mN3ckRQqNtA="
+typstDeps = []
+description = "PhD theses at TU Dortmund University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jannisspeer/u3tudo"
+
 [uastw-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/uastw-thesis-0.1.0.tar.gz"
 hash = "sha256-OSB1L2Y2+f1qFKig4HdRJhfBWQHbZVF5dHrG9j1f9R4="
@@ -48445,6 +50283,16 @@ license = [
 ]
 homepage = "https://github.com/fepfitra/ugm-presentation-unofficial"
 
+[ukw-bipg-unofficial-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/ukw-bipg-unofficial-thesis-0.1.0.tar.gz"
+hash = "sha256-lUf7mKxc5vDe8KXUQ8trR/7EECz1dAQSk7XkZY/7t6k="
+typstDeps = []
+description = "Template for Bachelor’s and Master’s Theses in accordance with the Graduation Regulations for the Game Research and Design program (Kazimierz Wielki University in Bydgoszcz"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ironupiwada/unofficial-ukw-thesis"
+
 [umbra."0.1.1"]
 url = "https://packages.typst.org/preview/umbra-0.1.1.tar.gz"
 hash = "sha256-jWwsmOcVIPdlYkTHHCkViz4NqPM8KjqfHnQUQZxgiPQ="
@@ -48868,6 +50716,33 @@ license = [
 ]
 homepage = "https://github.com/islatri/universal-jlu-thesis"
 
+[universal-tongji-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/universal-tongji-thesis-0.1.0.tar.gz"
+hash = "sha256-olkLU/OfIx/8Rn65Nnf6rk+k8VbsifJSnLunMw35KVc="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cetz_0_3_4",
+    "cheq_0_4_0",
+    "cuti_0_2_1",
+    "cuti_0_4_0",
+    "hydra_0_6_2",
+    "i-figured_0_1_0",
+    "i-figured_0_2_4",
+    "numbly_0_1_0",
+    "outrageous_0_3_0",
+    "pinit_0_1_3",
+    "pointless-size_0_1_2",
+    "tablex_0_0_8",
+    "wordometer_0_1_4",
+    "zh-format_0_1_0",
+    "zh-kit_0_1_0",
+]
+description = "同济大学学位论文模板。Tongji University Thesis Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xialugui/universal-tongji-thesis"
+
 [uniwarn."0.1.1"]
 url = "https://packages.typst.org/preview/uniwarn-0.1.1.tar.gz"
 hash = "sha256-sTGerNf9eBuuvl20yytfvQulfWiU5gtPZOB6GK0M0ho="
@@ -51144,6 +53019,16 @@ license = [
 ]
 homepage = "https://github.com/ZaninDavide/wicked"
 
+[wired-ieee."1.0.1"]
+url = "https://packages.typst.org/preview/wired-ieee-1.0.1.tar.gz"
+hash = "sha256-EDsDt0QRCen/PRHuUvAkBxEfxDVy1JVm9osLsLFqloQ="
+typstDeps = []
+description = "A multilanguage template for writing academic papers in the IEEE style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hugoocoto/wired-ieee"
+
 [wired-ieee."1.0.0"]
 url = "https://packages.typst.org/preview/wired-ieee-1.0.0.tar.gz"
 hash = "sha256-teY5aErfmWd6qQBR4QXf/5ZJthBARQkHnhnXPOCYRFs="
@@ -51560,6 +53445,16 @@ license = [
 ]
 homepage = "https://github.com/wardenxyz/xyznote"
 
+[xyzrender-rustyp."0.1.0"]
+url = "https://packages.typst.org/preview/xyzrender-rustyp-0.1.0.tar.gz"
+hash = "sha256-Bt7S/MeSwg+2AzOr/mlw88eRTRabFCp+S59WqK5+SQ4="
+typstDeps = []
+description = "Render XYZ molecular structures as publication-quality SVG graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/xyzrender-rustyp"
+
 [yagenda."0.1.0"]
 url = "https://packages.typst.org/preview/yagenda-0.1.0.tar.gz"
 hash = "sha256-DqfJMlm2fX+mObaf5e+MSPj6xj70yhNLK3X3S/T7inI="
@@ -52107,6 +54002,16 @@ license = [
 ]
 homepage = "https://github.com/tomeichlersmith/zen-zine"
 
+[zero."0.7.0"]
+url = "https://packages.typst.org/preview/zero-0.7.0.tar.gz"
+hash = "sha256-3OztpnZLSobcF9DgTDr68nbFg3l0wrv5ADJo5WP2GOo="
+typstDeps = []
+description = "Precise scientific number and unit formatting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/zero"
+
 [zero."0.6.1"]
 url = "https://packages.typst.org/preview/zero-0.6.1.tar.gz"
 hash = "sha256-pwSOcua6iqs2tAiFn2kvYDCLhWdJWwj+p+8HR2MY6D8="
@@ -52207,6 +54112,19 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/zero"
 
+[zero-calc."0.7.0"]
+url = "https://packages.typst.org/preview/zero-calc-0.7.0.tar.gz"
+hash = "sha256-jS28wS4n1/SdN5Nvh0SkSGaNohviy+mN2q08wdJhA+Q="
+typstDeps = [
+    "parsely_0_1_1",
+    "zero_0_7_0",
+]
+description = "Calculate and display operations with _Zero_ quantities and numbers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ants-Aare/zero-calc"
+
 [zh-format."0.1.0"]
 url = "https://packages.typst.org/preview/zh-format-0.1.0.tar.gz"
 hash = "sha256-OydCb8cQsUjj1GBpbB57pmNnkCWusm0JbJL9Ifl4kws="
