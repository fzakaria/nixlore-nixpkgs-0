From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat(typst): sync typst universe packages catalog
Date: Tue, 27 Oct 2026 16:33:44 +0000
Message-ID: <579699.patch.f778367c0734@nixpkgs.nixlore.dev>
In-Reply-To: <579699@nixpkgs.nixlore.dev>
References: <579699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579699/commits/f778367c0734766682c7ac59930e93ea67660ffe
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- 📦 add many new package versions (abntly, cetz `0.5.3`, codly `2.0.0`, merman, primaviz, typed-*, touying themes, etc.)
- ✨ include new university thesis and presentation templates
- 🔧 keep existing entries and dependency lists up to date
---
 .../typst/typst-packages-from-universe.toml   | 2682 +++++++++++++++++
 1 file changed, 2682 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index f1ff6e373a45..dfcc63420dd7 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -224,6 +224,45 @@ license = [
 ]
 homepage = "https://github.com/avonmoll/ifacconf-typst"
 
+[abntly."0.1.0"]
+url = "https://packages.typst.org/preview/abntly-0.1.0.tar.gz"
+hash = "sha256-ntvXR/4UStBM0OKR2p8S2m1oKXiETP8BwxEqYOhl1h0="
+typstDeps = [
+    "equate_0_3_3",
+    "glossarium_0_5_10",
+    "linguify_0_5_0",
+    "subpar_0_2_2",
+]
+description = "Academic works in the Brazilian ABNT standard (NBR 14724, 6023, 6024, 6027, 6028, 10520"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lucaslrodri/abntly"
+
+[abntyp."0.7.0"]
+url = "https://packages.typst.org/preview/abntyp-0.7.0.tar.gz"
+hash = "sha256-M/C9w600in6ntr5vRSdCmzlPfAqjulnpMELuIEhHsXI="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Format academic documents following Brazilian ABNT standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/abntyp"
+
+[abntyp."0.6.0"]
+url = "https://packages.typst.org/preview/abntyp-0.6.0.tar.gz"
+hash = "sha256-/razBYl/Tj5i2+SQEtAYF4oDe2/CPYD6kVCHh0CMhho="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Format academic documents following Brazilian ABNT standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/abntyp"
+
 [abntyp."0.1.5"]
 url = "https://packages.typst.org/preview/abntyp-0.1.5.tar.gz"
 hash = "sha256-wQbyR43xs8379jb4gyTxnvLx3WdPqpz82c/zfBC/QYM="
@@ -1400,6 +1439,18 @@ license = [
 ]
 homepage = "https://github.com/lf-/typst-algorithmic"
 
+[algorythmst."0.1.0"]
+url = "https://packages.typst.org/preview/algorythmst-0.1.0.tar.gz"
+hash = "sha256-YFlqy7lCtkOIycZHD37myjLNYDshqAYZUrsDBJesAY0="
+typstDeps = [
+    "lovelace_0_3_0",
+]
+description = "Beautiful pseudocode blocks for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/simo899t/algorythmst"
+
 [algotel."0.1.0"]
 url = "https://packages.typst.org/preview/algotel-0.1.0.tar.gz"
 hash = "sha256-lKzcPSAwPpli28wDGqPbc6T8VEIwWY6m9AqG7KXcKvw="
@@ -1575,6 +1626,16 @@ license = [
     "MIT",
 ]
 
+[animo."0.2.0"]
+url = "https://packages.typst.org/preview/animo-0.2.0.tar.gz"
+hash = "sha256-2B3tUv4Q2jm96UMDRX0PbPnv3ACcjrKkM1MB+wqeIaQ="
+typstDeps = []
+description = "Build dynamic HTML and static PDF presentations from a single source"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/reproducible-reporting/animo"
+
 [animo."0.1.1"]
 url = "https://packages.typst.org/preview/animo-0.1.1.tar.gz"
 hash = "sha256-OqPimttH/74dHnJk2pxitHozIG9BSkixgcgpoaVSiDE="
@@ -3418,6 +3479,16 @@ license = [
 ]
 homepage = "https://github.com/roland-KA/basic-report-typst-template"
 
+[basic-resume."0.2.10"]
+url = "https://packages.typst.org/preview/basic-resume-0.2.10.tar.gz"
+hash = "sha256-4BBgMWxbRl7IhNXzo3XlctU4zW07b/UGrR8HKgcYxiU="
+typstDeps = []
+description = "A simple, standard resume, designed to work well with ATS"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/stuxf/basic-typst-resume-template"
+
 [basic-resume."0.2.9"]
 url = "https://packages.typst.org/preview/basic-resume-0.2.9.tar.gz"
 hash = "sha256-iRPfdb+68aSFQNZ5D7YRx3O4zAFoVEo4wmgJTXJZahs="
@@ -3554,6 +3625,28 @@ license = [
 ]
 homepage = "https://github.com/stuxf/basic-typst-resume-template"
 
+[basic-resume-plus."0.3.0"]
+url = "https://packages.typst.org/preview/basic-resume-plus-0.3.0.tar.gz"
+hash = "sha256-N5S9CrkFeu3gfQY9lwbfHcUQ1fGHgPvqBuXCzeJZTH0="
+typstDeps = []
+description = "Create ATS-friendly resumes with a clean, standard layout"
+license = [
+    "Unlicense",
+]
+homepage = "https://codeberg.org/ressler/basic-resume-plus-typst-template"
+
+[basic-resume-plus."0.2.10"]
+url = "https://packages.typst.org/preview/basic-resume-plus-0.2.10.tar.gz"
+hash = "sha256-9R/DHSYGcWy8oHfX8YMrkaLDat4rgTxQWI2liIH4K+g="
+typstDeps = [
+    "iconic-salmon-svg_3_0_0",
+]
+description = "A simple, standard resume, designed to work well with ATS"
+license = [
+    "Unlicense",
+]
+homepage = "https://codeberg.org/ressler/basic-resume-plus-typst-template"
+
 [beago-suite."0.2.0"]
 url = "https://packages.typst.org/preview/beago-suite-0.2.0.tar.gz"
 hash = "sha256-TArY2vAuuXZLfgXTMNTg7Tbr0bcMrPUOmBmLnDkXdik="
@@ -3789,6 +3882,17 @@ license = [
 ]
 homepage = "https://github.com/Nasenbaer39/benplate"
 
+[bhs-school-bundle."0.3.3"]
+url = "https://packages.typst.org/preview/bhs-school-bundle-0.3.3.tar.gz"
+hash = "sha256-C3/lQropsnEmeVirpIxC+eicou3oXOXFkdv7TTGnFpY="
+typstDeps = [
+    "merman_0_3_0",
+]
+description = "Professional thesis and report template for vocational high schools in Austria following formal requirements of HAK/HAS and Kolleg Imst (Austria), easily customizable for other schools. The Template contains necassary headlines and examples for images, tables, citations, etc"
+license = [
+    "MIT",
+]
+
 [bhs-school-bundle."0.3.2"]
 url = "https://packages.typst.org/preview/bhs-school-bundle-0.3.2.tar.gz"
 hash = "sha256-rUMXZEgTl9+KfXr/4Y4e4GBxxZsvt3NvKZoSOYrod2s="
@@ -3841,6 +3945,16 @@ license = [
 ]
 homepage = "https://github.com/timontrettin/bht-thesis-template-typst"
 
+[biaoge."0.1.2"]
+url = "https://packages.typst.org/preview/biaoge-0.1.2.tar.gz"
+hash = "sha256-Ra/UR74NcgVPeeHUKJfqZ4J0iwhlOsoCEmlWov3KaZc="
+typstDeps = []
+description = "表哥 — Table toolkit for CSV grouping, cell merging, column splitting, and summary tables"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/typst-biaoge"
+
 [biaoge."0.1.1"]
 url = "https://packages.typst.org/preview/biaoge-0.1.1.tar.gz"
 hash = "sha256-dVPjDvCoUQCU6UzqHTVYu80ndyN63EYxoBeMjZT6ynU="
@@ -4458,6 +4572,23 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."5.2.0"]
+url = "https://packages.typst.org/preview/bookly-5.2.0.tar.gz"
+hash = "sha256-3e/7Me2SmRiNqCKyip2YD3WAppoe+L13cSeqvceMZ8U="
+typstDeps = [
+    "equate_0_3_3",
+    "hydra_0_6_3",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_1",
+    "subpar_0_2_2",
+]
+description = "A clean, customizable template for writing and publishing structured books with front matter, chapters, and consistent styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
 [bookly."5.1.1"]
 url = "https://packages.typst.org/preview/bookly-5.1.1.tar.gz"
 hash = "sha256-qo7Ege9tpxmHrjcIRyGmYGbHEuyzgzKRu7ksR3m9Oms="
@@ -4882,6 +5013,18 @@ license = [
 ]
 homepage = "https://github.com/bzindovic/typst-packages"
 
+[booktyps."0.1.1"]
+url = "https://packages.typst.org/preview/booktyps-0.1.1.tar.gz"
+hash = "sha256-JhAou/nGVFZQ6Slh/f0OVTpkidKcibvdoz2RSGbU8RQ="
+typstDeps = [
+    "uniwarn_0_1_1",
+]
+description = "The booktabs look for tables, read off the table's own structure, with lots of configurability"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zral0kh/booktyps"
+
 [booktyps."0.1.0"]
 url = "https://packages.typst.org/preview/booktyps-0.1.0.tar.gz"
 hash = "sha256-fAoZLz6hZlG2khxwhFaWroaDegNKURmI8WD7HjzlJvo="
@@ -5305,6 +5448,16 @@ license = [
 ]
 homepage = "https://github.com/inuEbisu/bubble-zju"
 
+[bulb."0.4.0"]
+url = "https://packages.typst.org/preview/bulb-0.4.0.tar.gz"
+hash = "sha256-vuur+4c7lLOSIL47qaVdeWlpEGGQIXTA13ASHpeH6I0="
+typstDeps = []
+description = "Image dithering plugin, powered by WASM"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mielpeeters/bulb-typst"
+
 [bulb."0.3.0"]
 url = "https://packages.typst.org/preview/bulb-0.3.0.tar.gz"
 hash = "sha256-PtxMdaecGBKdzTW9hyGV7Zc8NbnpjrZkj2jxAdIwfms="
@@ -5365,6 +5518,18 @@ license = [
     "MIT",
 ]
 
+[but-fit-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/but-fit-thesis-0.1.0.tar.gz"
+hash = "sha256-MFJ307tNkhy072isDGp9uXsz8imJ7bLm/oP5AI7eFGg="
+typstDeps = [
+    "drafting_0_2_2",
+]
+description = "Theses at FIT, Brno University of Technology"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/nesfit/fit-typst-template"
+
 [butterick-resume."0.1.1"]
 url = "https://packages.typst.org/preview/butterick-resume-0.1.1.tar.gz"
 hash = "sha256-tennMMOpG1DJUJKr6InbeFNmb0HAhp+RfjqDioa+XrM="
@@ -5415,6 +5580,19 @@ license = [
 ]
 homepage = "https://github.com/DJDuque/bye-ubc"
 
+[bypst."0.6.0"]
+url = "https://packages.typst.org/preview/bypst-0.6.0.tar.gz"
+hash = "sha256-yqL5Dx1jkIXcyJswlqgSHUqCvxbqoSrkvCH/0qihW6A="
+typstDeps = [
+    "codetastic_0_2_2",
+    "touying_0_8_0",
+]
+description = "Create BIPS-branded academic presentations with Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bips-hb/bips-typst"
+
 [bypst."0.5.0"]
 url = "https://packages.typst.org/preview/bypst-0.5.0.tar.gz"
 hash = "sha256-3UsiT7N+fhAu1ZPFfaCBH/IPluMaOfoo0D/iOuitSt4="
@@ -5914,6 +6092,16 @@ license = [
 ]
 homepage = "https://github.com/mayasheth/cardinal-su-thesis"
 
+[carrot-vvsu-report."1.0.0"]
+url = "https://packages.typst.org/preview/carrot-vvsu-report-1.0.0.tar.gz"
+hash = "sha256-QegZQp51FHb6YADj2+HLi3cl90nynwsMRKXVAwq8i6Y="
+typstDeps = []
+description = "Community template for VVSU reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/seinedkoda/typst-vvsu-report"
+
 [cartao."0.2.0"]
 url = "https://packages.typst.org/preview/cartao-0.2.0.tar.gz"
 hash = "sha256-EN47shdewOszij89m1kqWciX9C27PGTIfpJsV29zA+s="
@@ -5932,6 +6120,16 @@ license = [
     "MIT",
 ]
 
+[cartouche."0.1.0"]
+url = "https://packages.typst.org/preview/cartouche-0.1.0.tar.gz"
+hash = "sha256-IaZyivxlStXy1KkeZ1JmBNpb3H8ZGHRAZUquKZpHqgA="
+typstDeps = []
+description = "Place styled epigraphs anywhere on the page"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Paulmue0/cartouche"
+
 [casson-uom-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/casson-uom-thesis-0.1.1.tar.gz"
 hash = "sha256-K7J3knhLJtA7SZzC7KWCTksBps9B9sxRVkEuAQbb0sU="
@@ -6112,6 +6310,18 @@ license = [
 ]
 homepage = "https://github.com/andreasKroepelin/cetramed-polylux"
 
+[cetz."0.5.3"]
+url = "https://packages.typst.org/preview/cetz-0.5.3.tar.gz"
+hash = "sha256-cf4LM+22YtYsi78zoXKCbbwbUdWUhXti2gExEJQJf2Y="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Providing a drawing API inspired by TikZ and Processing"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/cetz-package/cetz"
+
 [cetz."0.5.2"]
 url = "https://packages.typst.org/preview/cetz-0.5.2.tar.gz"
 hash = "sha256-UV6cirE61a8MOthqdcT9daKHawncARq7sHi7b46M0CM="
@@ -6345,6 +6555,18 @@ license = [
 ]
 homepage = "https://github.com/ZhouRui-xzit/Cetz-Feynman-Lite"
 
+[cetz-fields."0.2.0"]
+url = "https://packages.typst.org/preview/cetz-fields-0.2.0.tar.gz"
+hash = "sha256-NjSMp6gEhZ2kcsc3wP+Gmgv5EgrfDygptZqbky+f98c="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Fast, configurable Coulomb-field diagrams drawn with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/lukahasch/cetz-fields"
+
 [cetz-fields."0.1.0"]
 url = "https://packages.typst.org/preview/cetz-fields-0.1.0.tar.gz"
 hash = "sha256-5+brzeCXgOvZzOQfqT6JR2oLjeRCYeyZtzXvxqEMTh8="
@@ -7638,6 +7860,26 @@ license = [
 ]
 homepage = "https://github.com/neruthes/typstpkg-cjk-unshrink"
 
+[clanker-slop-nicematrix."0.1.1"]
+url = "https://packages.typst.org/preview/clanker-slop-nicematrix-0.1.1.tar.gz"
+hash = "sha256-Lbmg+fvnpDVUI7Op5mzHVcVSC+DqkleT3CBfkg3yrqk="
+typstDeps = []
+description = "Draw matrices with dotted leaders, blocks and rules"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/coder56765/clanker-slop-nicematrix"
+
+[clanker-slop-nicematrix."0.1.0"]
+url = "https://packages.typst.org/preview/clanker-slop-nicematrix-0.1.0.tar.gz"
+hash = "sha256-gCnRwDpmGyPQ1+vGZhWMeHZgRql7m3MkJdnRRLjGeb0="
+typstDeps = []
+description = "Draw matrices with dotted leaders, blocks and rules"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/coder56765/clanker-slop-nicematrix"
+
 [clari-docs."0.1.0"]
 url = "https://packages.typst.org/preview/clari-docs-0.1.0.tar.gz"
 hash = "sha256-IN9hC9VhHgKwzx+5fSMkiW+e1NfOAwqgsS6LkI4ih4M="
@@ -7797,6 +8039,28 @@ license = [
 ]
 homepage = "https://github.com/ppgsi-lab/classic-ppgsi"
 
+[classic-thesis-uct."0.1.5"]
+url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.5.tar.gz"
+hash = "sha256-WodUwCFQM6Sdwy8t9JkIqABh9tDWzc6JXneUZdMtGjE="
+typstDeps = []
+description = "PhD thesis at the University of Cape Town in the Classic Thesis tradition"
+license = [
+    "GPL-2.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/james-hepworth/classic-thesis-uct"
+
+[classic-thesis-uct."0.1.4"]
+url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.4.tar.gz"
+hash = "sha256-GcS+ZIp7uQzTm6YlWxB5AxCo+jp+OcZbQSpAOBaDZvo="
+typstDeps = []
+description = "PhD thesis at the University of Cape Town in the Classic Thesis tradition"
+license = [
+    "GPL-2.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/james-hepworth/classic-thesis-uct"
+
 [classic-thesis-uct."0.1.3"]
 url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.3.tar.gz"
 hash = "sha256-WhueF8XXUzbgsQU5cfqIfsadJxxDlPI9H1G/h+GYGbM="
@@ -7866,6 +8130,17 @@ license = [
 ]
 homepage = "https://github.com/bxcowo/classic-uni-thesis"
 
+[classic-unipi-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/classic-unipi-thesis-0.1.0.tar.gz"
+hash = "sha256-mFHI529Jdotfh9my8lk8BiKKFBxXtD2GC+T3PBcifCY="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Thesis at the University of Pisa (unofficial"
+license = [
+    "MIT-0",
+]
+
 [classicthesis."0.1.0"]
 url = "https://packages.typst.org/preview/classicthesis-0.1.0.tar.gz"
 hash = "sha256-vwH5aDnDDNlki6Sb2OISLRHYMJ7esRudfLB6WPwDJhA="
@@ -8274,6 +8549,20 @@ license = [
 ]
 homepage = "https://github.com/ahmed-bahlaoui/clean-ensam"
 
+[clean-esi."0.1.0"]
+url = "https://packages.typst.org/preview/clean-esi-0.1.0.tar.gz"
+hash = "sha256-NKi4xyfkvqXARzmUk+KM/Ntsc+zjAbJws2Sf03YOCso="
+typstDeps = [
+    "booktabs_0_0_4",
+    "lovelace_0_3_1",
+    "zebraw_0_6_3",
+]
+description = "Final-year project (PFE) thesis for ESI Algiers, following the school's formatting standards"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Chamiln17/clean-esi"
+
 [clean-fuh."0.1.0"]
 url = "https://packages.typst.org/preview/clean-fuh-0.1.0.tar.gz"
 hash = "sha256-ckiIOYHU7gy+CF8TQF/jmkCJAlfkFXqdG4l08uLt8h0="
@@ -8874,6 +9163,26 @@ license = [
 ]
 homepage = "https://gitlab.hpi.de/robert.richter/typst-research-proposal-template/"
 
+[cleanified-hpi-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/cleanified-hpi-thesis-0.3.0.tar.gz"
+hash = "sha256-3U61goXk7UxMrxfi4lQ0B5zOQPfK6hCVXM4C/6yi7qY="
+typstDeps = []
+description = "A clean thesis template for Bachelor's and Master's theses at HPI, University of Potsdam"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/felixhoffmnn/hpi-thesis-template"
+
+[cleanified-hpi-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/cleanified-hpi-thesis-0.2.0.tar.gz"
+hash = "sha256-zSiYDlKQguTZFcKwbTM3PeIHOtNjjxbM5AasOtTyZcc="
+typstDeps = []
+description = "A clean thesis template for Bachelor's and Master's theses at HPI, University of Potsdam"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/felixhoffmnn/hpi-thesis-template"
+
 [cleanified-hpi-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/cleanified-hpi-thesis-0.1.0.tar.gz"
 hash = "sha256-i9PVHwzDggQOO3gJV3Ai702hftGqFve7248bcrxz37c="
@@ -9382,6 +9691,18 @@ license = [
 ]
 homepage = "https://github.com/Bynaryman/codez"
 
+[codly."2.0.0"]
+url = "https://packages.typst.org/preview/codly-2.0.0.tar.gz"
+hash = "sha256-uXwjpob7mzpGFtnFtaOzmvsfHfvWSEAmxY7i9CRNLe8="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Code blocks for Typst with line numbers, annotations, themes, and syntax-aware diffs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dherse/codly"
+
 [codly."1.3.0"]
 url = "https://packages.typst.org/preview/codly-1.3.0.tar.gz"
 hash = "sha256-rbwurMz3kfF4+MJmpyjLHeW88RPclvqnGRfiTJVm5us="
@@ -9796,6 +10117,26 @@ license = [
 ]
 homepage = "https://github.com/maucejo/community-cnam-thesis"
 
+[community-fmi-jena-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/community-fmi-jena-thesis-0.3.0.tar.gz"
+hash = "sha256-RgNniFNVnfV5QxETjlwkfBZcloWl6rd8sJcH89ixkg8="
+typstDeps = []
+description = "Theses at the Faculty of Mathematics and Computer Science (FMI), University of Jena"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/HerrMotz/Jena-FMI-Thesis-for-Typst"
+
+[community-fmi-jena-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/community-fmi-jena-thesis-0.2.0.tar.gz"
+hash = "sha256-jL1J66k+f4F/EeYt8t872IDqruHnODgGUYzft9k5wpM="
+typstDeps = []
+description = "Theses at the Faculty of Mathematics and Computer Science (FMI), University of Jena"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/HerrMotz/Jena-FMI-Thesis-for-Typst"
+
 [community-gzqy-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/community-gzqy-thesis-0.1.0.tar.gz"
 hash = "sha256-RvlRNRd8pwtP1R5TcZ2Y8Dh0xy1j12h9QABNLmUxynE="
@@ -9931,6 +10272,24 @@ license = [
 ]
 homepage = "https://gitlab.com/giacomogallina/commute"
 
+[comozeidex."0.3.1"]
+url = "https://packages.typst.org/preview/comozeidex-0.3.1.tar.gz"
+hash = "sha256-nL+yr9uVH0wVAig2rK++cZvoaqu9VgKt/Fog5Sj6NAE="
+typstDeps = []
+description = "Styled headings and helpers for building a hierarchical index or binder — areas, categories, IDs, and notes. "
+license = [
+    "MIT",
+]
+
+[comozeidex."0.3.0"]
+url = "https://packages.typst.org/preview/comozeidex-0.3.0.tar.gz"
+hash = "sha256-KFRgM9VFIv+YgQXm0Eh4H0Jh4R2U48GrOY5AZ3hAbNE="
+typstDeps = []
+description = "Styled headings and helpers for building a hierarchical index or binder — areas, categories, IDs, and notes. "
+license = [
+    "MIT",
+]
+
 [comozeidex."0.2.0"]
 url = "https://packages.typst.org/preview/comozeidex-0.2.0.tar.gz"
 hash = "sha256-m15IGCiMNYh378jk3s5cYMo9JVNyQuybraRp4FI067U="
@@ -10118,6 +10477,26 @@ license = [
 ]
 homepage = "https://github.com/ODAncona/confusion-matrix"
 
+[conic-toan."0.4.1"]
+url = "https://packages.typst.org/preview/conic-toan-0.4.1.tar.gz"
+hash = "sha256-NkIUnt9gQN4sTaNTR8TzNF12CWeU7CbNR6TFRGg/EVA="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
+[conic-toan."0.4.0"]
+url = "https://packages.typst.org/preview/conic-toan-0.4.0.tar.gz"
+hash = "sha256-ddlN9qXzuGsdyuyzQYkAxPBne4YL8mQrK0jZ3eDCETY="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
 [conic-toan."0.3.9"]
 url = "https://packages.typst.org/preview/conic-toan-0.3.9.tar.gz"
 hash = "sha256-vD0H1tQJm6eS/8QMeE4grJCg82+rhr9jGI6HOD6Jy3Q="
@@ -10262,6 +10641,18 @@ license = [
 ]
 homepage = "https://github.com/eusebe/typst-contexture"
 
+[convenient-karnaughs."1.0.0"]
+url = "https://packages.typst.org/preview/convenient-karnaughs-1.0.0.tar.gz"
+hash = "sha256-Qx4Pg2pUDKUuVv7i2vA6osh90e38G+RibioRApzqmFM="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Drawing Karnaugh maps made convenient—with batteries included"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/p-98/convenient-karnaughs"
+
 [coordy."0.1.0"]
 url = "https://packages.typst.org/preview/coordy-0.1.0.tar.gz"
 hash = "sha256-t0IDYptiuwA9SjvsOTJ//qIvC+rPZ5RbnLWWgg385+Y="
@@ -10416,6 +10807,17 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-crudo"
 
+[csan."0.7.1"]
+url = "https://packages.typst.org/preview/csan-0.7.1.tar.gz"
+hash = "sha256-lN5Khg1k71hygjl/7VdDz/OWGIlgNQAF/PKlR+c56WI="
+typstDeps = []
+description = "Generate Cutter call numbers for library cataloging"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/veralvx/csan"
+
 [ctheorems."2.0.0"]
 url = "https://packages.typst.org/preview/ctheorems-2.0.0.tar.gz"
 hash = "sha256-yOY2CbL4n1EHCW7mxAq7Xl8TKBYYN14FwWFlw3FYfDg="
@@ -10714,6 +11116,30 @@ license = [
 ]
 homepage = "https://github.com/nathan-ed/typst-package-ctz-euclide"
 
+[ctz-interval."0.1.0"]
+url = "https://packages.typst.org/preview/ctz-interval-0.1.0.tar.gz"
+hash = "sha256-vxWhi1onU3PI6R9G38mEJ7c2b68YWH5rzgB43DWxajQ="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw intervals on a number line, after ProfLycee"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/amjmeyer/ctz-interval"
+
+[cubst."0.1.0"]
+url = "https://packages.typst.org/preview/cubst-0.1.0.tar.gz"
+hash = "sha256-Ld2spYuUxWmk7ioqxOUbVHElJafWMzr7pLPn1I3tfVk="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw N*N Rubik's cubes, skewb, pyraminx, megaminx and Square-1 diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ANCuber/cubst"
+
 [cumcm-muban."0.4.0"]
 url = "https://packages.typst.org/preview/cumcm-muban-0.4.0.tar.gz"
 hash = "sha256-+fYW/GtAfmYMg7cO9I7qrTEVqWcOu+EFl5I4w2IOvSI="
@@ -10956,6 +11382,16 @@ license = [
 ]
 homepage = "https://github.com/csimide/cuti"
 
+[cv-nikudanngo."0.1.0"]
+url = "https://packages.typst.org/preview/cv-nikudanngo-0.1.0.tar.gz"
+hash = "sha256-Ns+3IPN5K1WjMCIw2/CuvTPORvYtj2xKJC45rGWHzRs="
+typstDeps = []
+description = "Create a Japanese-style résumé (履歴書) in the standard format used for job applications in Japan"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Nikudanngo/typst-ja-resume-template"
+
 [cv-soft-and-hard."0.1.0"]
 url = "https://packages.typst.org/preview/cv-soft-and-hard-0.1.0.tar.gz"
 hash = "sha256-mmOJjM+f4EfATDnGN7DgviAZkfJ4r+2XZHlr2GdSYGk="
@@ -11617,6 +12053,16 @@ license = [
 ]
 homepage = "https://github.com/micheledusi/Deckz"
 
+[deep-dish."0.1.0"]
+url = "https://packages.typst.org/preview/deep-dish-0.1.0.tar.gz"
+hash = "sha256-bgOVHn25b40F0JhZjaHLKpu2K8IgkEBcshMy8RJwHKg="
+typstDeps = []
+description = "Dictionary deep merge operations with customisable rules"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-deep-dish"
+
 [defined."0.1.0"]
 url = "https://packages.typst.org/preview/defined-0.1.0.tar.gz"
 hash = "sha256-4ON8im4nwdi8cydBmnwYRY7d8Qovu+X2+63G+Z8aEH4="
@@ -11757,6 +12203,16 @@ license = [
 ]
 homepage = "https://github.com/Otto-AA/definitely-not-tuw-thesis"
 
+[deixis."0.2.0"]
+url = "https://packages.typst.org/preview/deixis-0.2.0.tar.gz"
+hash = "sha256-XnMeiuR//Hbe11Mp3Ar6qdW9NKmSsHyg1fdE/O+zicQ="
+typstDeps = []
+description = "Typeset decoupled notes, connectors, and spatial highlights"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/inspiros/typst-deixis"
+
 [deixis."0.1.1"]
 url = "https://packages.typst.org/preview/deixis-0.1.1.tar.gz"
 hash = "sha256-SKpRFOYAJFOvV6vmsCfqvPR6ZNKmQGG3R1Ofg5NEduU="
@@ -11916,6 +12372,22 @@ license = [
 ]
 homepage = "https://github.com/Xyndra/typst_dgs"
 
+[dhbw-oderso."2.4.1"]
+url = "https://packages.typst.org/preview/dhbw-oderso-2.4.1.tar.gz"
+hash = "sha256-v0o50Z9cg5s8fs7QwxlxVXkXemJC3jVGZZsRcikGsFg="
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
 [dhbw-oderso."2.4.0"]
 url = "https://packages.typst.org/preview/dhbw-oderso-2.4.0.tar.gz"
 hash = "sha256-qlKEZ7vVY2nQujhkJlKe0aaTpR78tIhqVRtV11QxREw="
@@ -11964,6 +12436,16 @@ license = [
 ]
 homepage = "https://github.com/dhbw-typst/oderso-template"
 
+[diagraph."0.3.8"]
+url = "https://packages.typst.org/preview/diagraph-0.3.8.tar.gz"
+hash = "sha256-hMXadYMWsPXiDmSvG7mXry82oFivuDNlQcdHl1BluY8="
+typstDeps = []
+description = "Draw graphs with Graphviz. Use mathematical formulas as labels"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Robotechnic/diagraph.git"
+
 [diagraph."0.3.7"]
 url = "https://packages.typst.org/preview/diagraph-0.3.7.tar.gz"
 hash = "sha256-6TnXXx0zQzZryH6L7Dh5EICe39sZM9la7OQc+wbWK6M="
@@ -12319,6 +12801,24 @@ license = [
 ]
 homepage = "https://github.com/ParaN3xus/digestify"
 
+[digidraw."0.9.4"]
+url = "https://packages.typst.org/preview/digidraw-0.9.4.tar.gz"
+hash = "sha256-C427e1097kPPw/O2Dvi4k2EuejffocXpJKcMwH4y6vA="
+typstDeps = [
+    "alertoni_1_0_0",
+    "cetz_0_5_2",
+    "chribel_1_2_0",
+    "cmarker_0_1_10",
+    "tableau-icons_0_347_0",
+    "tidy_0_4_3",
+    "tiptoe_0_4_0",
+]
+description = "Drawing digital timing diagrams with style and (almost all of) the WaveDrom syntax"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-digidraw"
+
 [digidraw."0.9.3"]
 url = "https://packages.typst.org/preview/digidraw-0.9.3.tar.gz"
 hash = "sha256-jkP0kbUblXRw7fCxJDy4QgM6X9i3MzvsqjMLZvxWQV8="
@@ -12580,6 +13080,28 @@ license = [
     "MIT",
 ]
 
+[dorost."0.2.0"]
+url = "https://packages.typst.org/preview/dorost-0.2.0.tar.gz"
+hash = "sha256-f1mm1U7Rul4Q5rPL8z7pcVTGGWM0EI5a2QQAYTIirDE="
+typstDeps = []
+description = "Compose English, Persian, and mixed-script documents"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/alirezaopmc/dorost"
+
+[dorost."0.1.1"]
+url = "https://packages.typst.org/preview/dorost-0.1.1.tar.gz"
+hash = "sha256-ADMay3UF7R7DoOiFLuYmeXdyQBIVDx3Eut2aBrzp9bE="
+typstDeps = []
+description = "Compose English, Persian, and mixed-script documents"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/alirezaopmc/dorost"
+
 [dovenv."0.1.0"]
 url = "https://packages.typst.org/preview/dovenv-0.1.0.tar.gz"
 hash = "sha256-H0yY6dW6FwFTkTE6K8A0UmjSbPbIFuh+RH2ggD6JbZw="
@@ -12753,6 +13275,29 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-droplet"
 
+[dsek."0.1.0"]
+url = "https://packages.typst.org/preview/dsek-0.1.0.tar.gz"
+hash = "sha256-lEoFbUKrsB8GEp1IOnWAwTVHzx+aQqeSRLnqUcYGBzE="
+typstDeps = [
+    "datify_1_3_0",
+    "tidy_0_4_3",
+]
+description = "Document types for the D-guild's various documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dsek-LTH/dsek-typst"
+
+[dsviz."0.1.0"]
+url = "https://packages.typst.org/preview/dsviz-0.1.0.tar.gz"
+hash = "sha256-FQyx+zsm4bGd6Q+sUwce6MIbvsspsZvE/PhGchNPbEA="
+typstDeps = []
+description = "Draw data-structure diagrams from a compact text DSL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wesleyel/dsviz"
+
 [dtree."0.1.1"]
 url = "https://packages.typst.org/preview/dtree-0.1.1.tar.gz"
 hash = "sha256-KTJ+Us6XVsZqcf8y2dKrDvtfwHKskg1Pxsd61UlbRBU="
@@ -12809,6 +13354,16 @@ license = [
 ]
 homepage = "https://github.com/DVDTSB/dvdtyp"
 
+[ea-nasir."0.1.1"]
+url = "https://packages.typst.org/preview/ea-nasir-0.1.1.tar.gz"
+hash = "sha256-QoMAEm8jl37hJPUEXjqvpjcXTWbDISfQh0qW/giWxfs="
+typstDeps = []
+description = "Plaintext accounting: manage accounts and transactions for multiple currencies and create reports from that. Parse and process beancount files"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/runjak/ea-nasir"
+
 [ea-nasir."0.1.0"]
 url = "https://packages.typst.org/preview/ea-nasir-0.1.0.tar.gz"
 hash = "sha256-en3SQAZoXD+ADdm4WUWYqb2n58mvEWNKtjEr5tQs3zg="
@@ -12819,6 +13374,23 @@ license = [
 ]
 homepage = "https://codeberg.org/runjak/ea-nasir"
 
+[earthrise-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/earthrise-thesis-0.1.0.tar.gz"
+hash = "sha256-DayyFaDvOB1o2tAx3QdZxWqBm+Bw04hoOrMl03FJbwE="
+typstDeps = [
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+    "glossarium_0_5_9",
+    "physica_0_9_5",
+    "subpar_0_2_2",
+    "zero_0_5_0",
+]
+description = "Doctoral thesis in print and digital editions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AndrejOrsula/earthrise_thesis_template"
+
 [easy-abi-ausarbeitung."0.1.0"]
 url = "https://packages.typst.org/preview/easy-abi-ausarbeitung-0.1.0.tar.gz"
 hash = "sha256-UyrNdnu35NxweUyly1fkIPsvtTdQzrTzs/yumkJ/YxA="
@@ -12829,6 +13401,18 @@ license = [
 ]
 homepage = "https://github.com/kn0kh/easy-abi-ausarbeitung"
 
+[easy-hgb-thesis."0.2.3"]
+url = "https://packages.typst.org/preview/easy-hgb-thesis-0.2.3.tar.gz"
+hash = "sha256-cW6Ee5ggexpZNZYx4a7NYc/PkVSH673TgHnV5U4UZvI="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor's, master's thesis or protocols for the FH Upper Austria, especially campus Hagenberg"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/TimerErTim/hagenberg-thesis-typst"
+
 [easy-hgb-thesis."0.2.2"]
 url = "https://packages.typst.org/preview/easy-hgb-thesis-0.2.2.tar.gz"
 hash = "sha256-B+2WG6Rw9ZNy+HvWPh5ludYhvtS+XNYHTvYEzcOdRFs="
@@ -12879,6 +13463,16 @@ license = [
 ]
 homepage = "https://github.com/TimerErTim/hagenberg-thesis-typst"
 
+[easy-internship."0.1.0"]
+url = "https://packages.typst.org/preview/easy-internship-0.1.0.tar.gz"
+hash = "sha256-BAjkE+I5EM9pV3G2TbgF7bafck/8bxhbtnt8e2ILago="
+typstDeps = []
+description = "Internship and school reports with cover and logos"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/PierreLapolla/easy-internship"
+
 [easy-paper."0.2.2"]
 url = "https://packages.typst.org/preview/easy-paper-0.2.2.tar.gz"
 hash = "sha256-zt7ui+1b+4LeqPAFXb2SZ04guoOm+foITYnwEKPoWLs="
@@ -13276,6 +13870,20 @@ license = [
     "MIT",
 ]
 
+[eggs."0.10.0"]
+url = "https://packages.typst.org/preview/eggs-0.10.0.tar.gz"
+hash = "sha256-H0q4/NN8lAFw9YmWkyACfVMqX8C0VA9f5P1lc9FiylI="
+typstDeps = [
+    "elembic_1_1_1",
+    "headcount_0_1_1",
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://sr.ht/~retroflexivity/eggs/"
+
 [eggs."0.9.0"]
 url = "https://packages.typst.org/preview/eggs-0.9.0.tar.gz"
 hash = "sha256-Tw4qQw/kFqrZAQ6kdOnybaBL2IadsQE8UUih9lOC1DI="
@@ -13842,6 +14450,18 @@ license = [
     "MIT",
 ]
 
+[elsevier-cas-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/elsevier-cas-unofficial-0.1.0.tar.gz"
+hash = "sha256-xwCwAWlGilfq/LaBVqR3Ymj6LiUJzBv6LkyEeT+fCes="
+typstDeps = []
+description = "Articles for Elsevier journals in the CAS layout"
+license = [
+    "MIT",
+    "MIT-0",
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/CarloLucibello/elsevier-cas.typ"
+
 [elsevier-replica."0.1.0"]
 url = "https://packages.typst.org/preview/elsevier-replica-0.1.0.tar.gz"
 hash = "sha256-o1IUljQZYsG07P89VYzDL0yAUu7Jv8jf19hNjPK7DEI="
@@ -13896,6 +14516,18 @@ license = [
     "GPL-3.0-or-later",
 ]
 
+[emergraph."0.1.0"]
+url = "https://packages.typst.org/preview/emergraph-0.1.0.tar.gz"
+hash = "sha256-oUpmg+OSV1T6Uxj++a6XPSaZj5kKIM2NP+VR2NrOSbc="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for H.T. Odum's Energy Systems Language blocks and diagrams"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/luciodias/emergraph"
+
 [endfield-doc."0.1.2"]
 url = "https://packages.typst.org/preview/endfield-doc-0.1.2.tar.gz"
 hash = "sha256-XeAR4WF1vTYe+x8Fk+Fmeyf5jRcNAbORWINadWBlqrM="
@@ -14282,6 +14914,21 @@ license = [
     "MIT",
 ]
 
+[ethz-iis-assignment."1.0.1"]
+url = "https://packages.typst.org/preview/ethz-iis-assignment-1.0.1.tar.gz"
+hash = "sha256-NqVuMV5X38gJI3TEenu4VZXRfyI9s/32QKppEvSjOfM="
+typstDeps = [
+    "cetz_0_5_2",
+    "ethz-iis-thesis_1_0_0",
+    "gentle-clues_1_3_1",
+    "timeliney_0_4_0",
+]
+description = "ETH Zurich IIS thesis assignment sheet template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
 [ethz-iis-assignment."1.0.0"]
 url = "https://packages.typst.org/preview/ethz-iis-assignment-1.0.0.tar.gz"
 hash = "sha256-1igZuf92d5mG/JNbHrrvR7YhVYi8HQ0dNfHabfLC4ZI="
@@ -14297,6 +14944,21 @@ license = [
 ]
 homepage = "https://github.com/pulp-platform/iis-typst"
 
+[ethz-iis-dissertation."2.0.0"]
+url = "https://packages.typst.org/preview/ethz-iis-dissertation-2.0.0.tar.gz"
+hash = "sha256-7vDeoEFpjeLIAcj9bRvY2UkF8gz8h7SUhuPso3CSaTM="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_5_2",
+    "ethz-iis-thesis_1_0_0",
+    "gentle-clues_1_3_1",
+]
+description = "ETH Zurich IIS PhD dissertation template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
 [ethz-iis-dissertation."1.0.0"]
 url = "https://packages.typst.org/preview/ethz-iis-dissertation-1.0.0.tar.gz"
 hash = "sha256-6Tbdh2ExFFc3J+FpfDOqThhQnNwmy4bQa3l6aF21lPU="
@@ -14312,6 +14974,23 @@ license = [
 ]
 homepage = "https://github.com/pulp-platform/iis-typst"
 
+[ethz-iis-research-plan."1.0.1"]
+url = "https://packages.typst.org/preview/ethz-iis-research-plan-1.0.1.tar.gz"
+hash = "sha256-nv/2OOqXzR0dVVqOt5YRO3F+ph6OJIvL9htEyjK6Skk="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_5_2",
+    "cetz-plot_0_1_4",
+    "ethz-iis-thesis_1_0_0",
+    "gentle-clues_1_3_1",
+    "timeliney_0_4_0",
+]
+description = "ETH Zurich IIS PhD research plan template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
 [ethz-iis-research-plan."1.0.0"]
 url = "https://packages.typst.org/preview/ethz-iis-research-plan-1.0.0.tar.gz"
 hash = "sha256-yXSad6eNFHoXEbxa0531bmA0M5Xq+fIj84Io5+c1QDQ="
@@ -14329,6 +15008,22 @@ license = [
 ]
 homepage = "https://github.com/pulp-platform/iis-typst"
 
+[ethz-iis-thesis."1.0.1"]
+url = "https://packages.typst.org/preview/ethz-iis-thesis-1.0.1.tar.gz"
+hash = "sha256-KYypXpwQZO/sDm3fw0FsCz8IpKmP7G1XMkGF0Xo9lM0="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_5_2",
+    "ethz-iis-thesis_1_0_0",
+    "finite_0_5_1",
+    "gentle-clues_1_3_1",
+]
+description = "ETH Zurich IIS thesis/semester project report template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
 [ethz-iis-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/ethz-iis-thesis-1.0.0.tar.gz"
 hash = "sha256-qbEtjNkWHNH8kCufq5L3nPSXJGYm8UtBcTkGxLzHHgc="
@@ -14380,6 +15075,17 @@ license = [
 ]
 homepage = "https://github.com/gmborjasb/euler-math"
 
+[exam-zh-next."0.1.0"]
+url = "https://packages.typst.org/preview/exam-zh-next-0.1.0.tar.gz"
+hash = "sha256-/PlLi3cM7RerF9GkIKYJSlxQyKMxiVUfuvueXNXWe+w="
+typstDeps = []
+description = "Chinese exam papers with student and teacher versions"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/pku-lemonade/exam-zh-next"
+
 [examify."0.1.2"]
 url = "https://packages.typst.org/preview/examify-0.1.2.tar.gz"
 hash = "sha256-QEiZEFgeMlVqMR0n9VujShiPUvS+NFwUsTlrbp/7pLU="
@@ -14483,6 +15189,19 @@ license = [
     "Unlicense",
 ]
 
+[examy."0.4.0"]
+url = "https://packages.typst.org/preview/examy-0.4.0.tar.gz"
+hash = "sha256-f70EMvOFIqssuZMSNeNGC54ok5ktUDnGKLBn/pruGDQ="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Template for writing exams, quizzes, and homework with automatic numbering, points, and cross-references"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/siefkenj/typst-examy"
+
 [examy."0.3.0"]
 url = "https://packages.typst.org/preview/examy-0.3.0.tar.gz"
 hash = "sha256-jy8RhOK84d7UBru+jyKPBFEDFxpduSh8ALDdwxlEXhI="
@@ -14519,6 +15238,35 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/exemel"
 
+[exercise-bank."0.8.0"]
+url = "https://packages.typst.org/preview/exercise-bank-0.8.0.tar.gz"
+hash = "sha256-4uhncG/48kjaDj+6VzzTMWtrNtg91XVy6P3PAdTqrhI="
+typstDeps = [
+    "beautitled_0_3_1",
+    "taskize_0_2_10",
+    "tiaoma_0_3_0",
+    "wrap-it_0_1_1",
+]
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
+[exercise-bank."0.7.0"]
+url = "https://packages.typst.org/preview/exercise-bank-0.7.0.tar.gz"
+hash = "sha256-Wj5T0UWSvUUUWqlGsPK1yuSRwk78TNSmCk/uxV8Br+A="
+typstDeps = [
+    "beautitled_0_3_1",
+    "tiaoma_0_3_0",
+    "wrap-it_0_1_1",
+]
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
 [exercise-bank."0.6.5"]
 url = "https://packages.typst.org/preview/exercise-bank-0.6.5.tar.gz"
 hash = "sha256-htkdFY6ofP8LoAGdKJCgH4T3G6+7Jzlj0+3qWTal3E0="
@@ -14718,6 +15466,16 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-xml-table-parser"
 
+[exp-resume."0.2.0"]
+url = "https://packages.typst.org/preview/exp-resume-0.2.0.tar.gz"
+hash = "sha256-c3srHzCaGccl305iiGT29MzxJODHiPd5HnVzJYG8wzA="
+typstDeps = []
+description = "ATS-friendly resume with configurable sections and contact links"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/tahzeer/exp-resume-template"
+
 [exp-resume."0.1.2"]
 url = "https://packages.typst.org/preview/exp-resume-0.1.2.tar.gz"
 hash = "sha256-w5nQbLaXfD+9+MEU0FlHy5e5OaDQwr0kdmCCpRtoLuc="
@@ -15105,6 +15863,20 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
+[faboxyst."0.3.0"]
+url = "https://packages.typst.org/preview/faboxyst-0.3.0.tar.gz"
+hash = "sha256-L63jYqERL4uhD06qVFnkSVpN8ErjVzxV22sOSMbQzkQ="
+typstDeps = [
+    "cetz_0_5_2",
+    "longops_0_2_0",
+    "nibart_0_3_0",
+]
+description = "Draw RTL-aware boxes, paper components, frames, and covers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/faboxyst"
+
 [faboxyst."0.1.0"]
 url = "https://packages.typst.org/preview/faboxyst-0.1.0.tar.gz"
 hash = "sha256-BYRznkgzngoaYoQC4INhuTEt09Uu6EoGVrlAyaMxDAk="
@@ -15202,6 +15974,36 @@ license = [
     "MIT-0",
 ]
 
+[fancy-uc3m-thesis."1.0.1"]
+url = "https://packages.typst.org/preview/fancy-uc3m-thesis-1.0.1.tar.gz"
+hash = "sha256-3zkY2FQlfGhmB6F5+Q09hNI8iOI4hkFWK0/ZD3fRmr0="
+typstDeps = [
+    "gantty_0_5_1",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor/master thesis template for Universidad Carlos III de Madrid"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/guluc3m/uc3m-thesis-typst"
+
+[fancy-uc3m-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/fancy-uc3m-thesis-1.0.0.tar.gz"
+hash = "sha256-ySRYN9OpkdGa+w88vkSaso/YhE7qYacyJu0huXJZhYs="
+typstDeps = [
+    "gantty_0_5_1",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor/master thesis template for Universidad Carlos III de Madrid"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/guluc3m/uc3m-thesis-typst"
+
 [fancy-units."0.1.1"]
 url = "https://packages.typst.org/preview/fancy-units-0.1.1.tar.gz"
 hash = "sha256-T5+jI23IzepSp4YHaPM4unZ547rvZieHmmYgjBz/ud0="
@@ -15234,6 +16036,22 @@ license = [
 ]
 homepage = "https://github.com/austinyu/fantastic-cv"
 
+[farfadet."0.2.0"]
+url = "https://packages.typst.org/preview/farfadet-0.2.0.tar.gz"
+hash = "sha256-wPy/HgV49+gxRwpMKQ5bmPdZ60/Dw/F5+j377FFBb08="
+typstDeps = [
+    "cetz_0_5_3",
+    "codly_2_0_0",
+    "ficons_0_1_0",
+    "wrap-it_0_1_1",
+]
+description = "Lay out French maths lessons, exercises and tests"
+license = [
+    "EUPL-1.2",
+    "MIT-0",
+]
+homepage = "https://forge.apps.education.fr/romaindeschamps/farfadet"
+
 [fast-layout."0.1.0"]
 url = "https://packages.typst.org/preview/fast-layout-0.1.0.tar.gz"
 hash = "sha256-L9FgtO7uuiRjRyfLchPwx3GBwNc4uv+qzslbuWwlkrY="
@@ -15288,6 +16106,40 @@ license = [
 ]
 homepage = "https://github.com/yangyuchenhahaha/-typst-"
 
+[fei-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/fei-thesis-1.0.0.tar.gz"
+hash = "sha256-LwpeKpH50K4jzbN4DVWNaykwKI/oef/EVmOBEOh9puU="
+typstDeps = [
+    "abbr_0_3_1",
+    "algorithmic_1_0_7",
+    "chemformula_0_1_3",
+    "mitex_0_2_7",
+    "numbly_0_1_0",
+    "physica_0_9_8",
+]
+description = "Official template for writing thesis on Slovak University of Technology in Bratislava Faculty of Electrical Engineering and Information Technology  (STU FEI"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OskarMihalik/fei-thesis"
+
+[fei-thesis."0.0.8"]
+url = "https://packages.typst.org/preview/fei-thesis-0.0.8.tar.gz"
+hash = "sha256-5nZ01RW2dkV0qBFMYuSerAZMoHTCgaaqrb0sK9D5nFE="
+typstDeps = [
+    "abbr_0_3_1",
+    "algorithmic_1_0_7",
+    "chemformula_0_1_3",
+    "mitex_0_2_7",
+    "numbly_0_1_0",
+    "physica_0_9_8",
+]
+description = "Official template for writing thesis on Slovak University of Technology in Bratislava Faculty of Electrical Engineering and Information Technology  (STU FEI"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OskarMihalik/fei-thesis"
+
 [fei-thesis."0.0.7"]
 url = "https://packages.typst.org/preview/fei-thesis-0.0.7.tar.gz"
 hash = "sha256-wZxs1Q9Qa8WexiGWTxcUk5/VuaaEbGK8R9CSaDbQEeM="
@@ -15825,6 +16677,16 @@ license = [
 ]
 homepage = "https://github.com/ykrem/fitch"
 
+[fittable."0.0.1"]
+url = "https://packages.typst.org/preview/fittable-0.0.1.tar.gz"
+hash = "sha256-c9gqh83LTYeE1DBtx7xprHxKhAfg8BoY9iZ4RALX4wA="
+typstDeps = []
+description = "Distribute leftover space into `auto` columns of a table or a grid"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ybbyoddfe/fittable"
+
 [flagada."1.0.1"]
 url = "https://packages.typst.org/preview/flagada-1.0.1.tar.gz"
 hash = "sha256-B9yP1QmuOLMYa8KM3bzNya4evE3XN7xIlWAJqUazyh4="
@@ -16747,6 +17609,16 @@ license = [
 ]
 homepage = "https://github.com/liuguangxi/fractusist"
 
+[frame-it."2.1.0"]
+url = "https://packages.typst.org/preview/frame-it-2.1.0.tar.gz"
+hash = "sha256-lHQyESgfi1dN0VI4XjGgwq2FUu98JE0j7qdpjuKb0Oo="
+typstDeps = []
+description = "Define theorems with seamless syntax and easy custom styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/marc-thieme/frame-it"
+
 [frame-it."2.0.0"]
 url = "https://packages.typst.org/preview/frame-it-2.0.0.tar.gz"
 hash = "sha256-YXkMw1kWlcKVnPlMiI5jRwhP2ezhT2qVSCvzYqHocsw="
@@ -16956,6 +17828,16 @@ license = [
 ]
 homepage = "https://github.com/cetkovicaleksa/ftn77-thesis"
 
+[fubell."0.2.1"]
+url = "https://packages.typst.org/preview/fubell-0.2.1.tar.gz"
+hash = "sha256-4pCNaMw078iF18daKyQvuvgNY/N9eIX9GiJIzrL6c3s="
+typstDeps = []
+description = "Thesis template for National Taiwan University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/confusedkernel/fubell"
+
 [fubell."0.2.0"]
 url = "https://packages.typst.org/preview/fubell-0.2.0.tar.gz"
 hash = "sha256-BbMbetDQlpalUZ/FrGZf2yVz08KKoSc+uKrk/VWlmsE="
@@ -17033,6 +17915,16 @@ license = [
 ]
 homepage = "https://github.com/ludwig-austermann/typst-funarray"
 
+[functable."0.2.1"]
+url = "https://packages.typst.org/preview/functable-0.2.1.tar.gz"
+hash = "sha256-y9E0fcqFH66Xlgiam369PnDhxcycmJ8AFEdZCi3PFyQ="
+typstDeps = []
+description = "Sign, variation, and convexity tables in the French tkz-tab style, plus value tables (tableaux de valeurs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-functable"
+
 [functable."0.2.0"]
 url = "https://packages.typst.org/preview/functable-0.2.0.tar.gz"
 hash = "sha256-3prNOrse9JF0ljHXBjtDm32OmoXU/2k1pjcSx7kZyog="
@@ -17110,6 +18002,17 @@ license = [
 ]
 homepage = "https://github.com/Wallbreaker5th/fuzzy-cnoi-statement"
 
+[fy-docs-i18n."0.1.0"]
+url = "https://packages.typst.org/preview/fy-docs-i18n-0.1.0.tar.gz"
+hash = "sha256-yCHGHN1nprI2LjasuNozEpPGzQ0KD0lnpzSXglv9GyA="
+typstDeps = []
+description = "Query multilingual text with configurable language matching"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Fengyang-Conglomerate/fy-docs-typst-i18n"
+
 [fyrst-ru-labreport."0.1.0"]
 url = "https://packages.typst.org/preview/fyrst-ru-labreport-0.1.0.tar.gz"
 hash = "sha256-RC/HAKUic0fHniU1UNL4lsTmd9d+l+ZseEU7f4cVv+c="
@@ -18424,6 +19327,18 @@ license = [
 ]
 homepage = "https://github.com/rice8y/glotter"
 
+[goldstitch."0.1.0"]
+url = "https://packages.typst.org/preview/goldstitch-0.1.0.tar.gz"
+hash = "sha256-PaRYHlfwGjQD0iuCyIsfFEOurmEUrVWHsUI+/s2dcss="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "Draw coupled-cluster Goldstone diagrams from compact notation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/robertodr/ccdiagrams"
+
 [golixp-resume-zh-cn."0.1.2"]
 url = "https://packages.typst.org/preview/golixp-resume-zh-cn-0.1.2.tar.gz"
 hash = "sha256-3FD3O8yoin37hSjQbS4BFtQY+po2Zd/ZhIo7l4wBBV4="
@@ -18656,6 +19571,18 @@ license = [
 ]
 homepage = "https://github.com/euwbah/graph-gen"
 
+[grayness."0.8.0"]
+url = "https://packages.typst.org/preview/grayness-0.8.0.tar.gz"
+hash = "sha256-pTTYhN7ISosBj1/jW96d81wthnZYM11W6okGDs/5KcE="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Simple image editing capabilities like converting to grayscale and cropping via a WASM plugin"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/nineff/grayness"
+
 [grayness."0.7.0"]
 url = "https://packages.typst.org/preview/grayness-0.7.0.tar.gz"
 hash = "sha256-F/JBSNRTGez4YNpcGjqOXbeXqAKtY6na9jASb+rbdRE="
@@ -19136,6 +20063,21 @@ license = [
 ]
 homepage = "https://github.com/chaoticgoodcomputing/typst-resume-starter"
 
+[guido."0.2.0"]
+url = "https://packages.typst.org/preview/guido-0.2.0.tar.gz"
+hash = "sha256-5dltbRuGQuj+/CLvdN8F/Wnm0jNkHyN2sD5mTjgP/G8="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "gentle-clues_1_3_1",
+    "hydra_0_6_3",
+]
+description = "An opinionated template for short guides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-guido"
+
 [guido."0.1.0"]
 url = "https://packages.typst.org/preview/guido-0.1.0.tar.gz"
 hash = "sha256-CppM7FpXyrZi7n6ioLaUjVcj3bRKiscMr7JkI2XhON0="
@@ -20674,6 +21616,25 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-heroic"
 
+[hes-so-core."0.1.0"]
+url = "https://packages.typst.org/preview/hes-so-core-0.1.0.tar.gz"
+hash = "sha256-wKWOH0LB+lKtlVcc30LSkEZ+X9hArlWSR1jhsDbTUjo="
+typstDeps = [
+    "cheq_0_4_0",
+    "codelst_2_0_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "glossarium_0_5_10",
+    "icu-datetime_0_2_2",
+    "mmdr_0_2_2",
+    "wordometer_0_1_6",
+]
+description = "Common library for most HES-SO templates and packages"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HES-SO/Typst-HES-SO-core"
+
 [hetvid."0.2.1"]
 url = "https://packages.typst.org/preview/hetvid-0.2.1.tar.gz"
 hash = "sha256-LoEFGE9I+RvuqNMh1dgIGIncMKpttWAAZr2JoUqHhAc="
@@ -21664,6 +22625,18 @@ license = [
 ]
 homepage = "https://github.com/pammacdotnet/IJIMAI"
 
+[ilkman."0.1.0"]
+url = "https://packages.typst.org/preview/ilkman-0.1.0.tar.gz"
+hash = "sha256-9xZwsMcOV+FLogHH5HqxrtxDI20JVv0eFcnLVAkRICw="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "Modular book and slide kit with one design language: im- components, palettes, generative covers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ilkermansur/ilkman"
+
 [illc-mol-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/illc-mol-thesis-0.2.0.tar.gz"
 hash = "sha256-aQisDHYRzCywWs1ayT5nRFO64F2bBPUJJgANhEGZSsk="
@@ -22262,6 +23235,16 @@ license = [
 ]
 homepage = "https://github.com/euwbah/intextual"
 
+[intl-math."0.1.1"]
+url = "https://packages.typst.org/preview/intl-math-0.1.1.tar.gz"
+hash = "sha256-OYLxZdjQ3Wk36+vG/IdZ6vhKrka+JkSTu+fKKA+wi6s="
+typstDeps = []
+description = "Math operators that print in the document's language: you write sin(x) and it typesets sen(x) in Spanish, sin(x) in English. New languages can be added without forking"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/intl-math"
+
 [intl-math."0.1.0"]
 url = "https://packages.typst.org/preview/intl-math-0.1.0.tar.gz"
 hash = "sha256-+Kr75Uj7vdnuDOLGdOZlYQ5iW3/PoPDhG3fyc4di+CM="
@@ -22294,6 +23277,16 @@ license = [
 ]
 homepage = "https://github.com/ck3d/typst2commonmark"
 
+[invar."0.1.0"]
+url = "https://packages.typst.org/preview/invar-0.1.0.tar.gz"
+hash = "sha256-5WdSpM9cfefDA3crPXpB+SCsOWdGg+U17nfnabfTvDA="
+typstDeps = []
+description = "Precision invoices with expressive typography"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/haydn/invar"
+
 [invaria."0.2.0"]
 url = "https://packages.typst.org/preview/invaria-0.2.0.tar.gz"
 hash = "sha256-3HIT/a28XqsGOF1/0UQdPA3tCgk5/zsEISYgV2gKRRk="
@@ -23312,6 +24305,16 @@ license = [
 ]
 homepage = "https://github.com/tianyi-smile/itemize"
 
+[itemplate."0.5.0"]
+url = "https://packages.typst.org/preview/itemplate-0.5.0.tar.gz"
+hash = "sha256-DJkikSnwAG0cECHjnYRbl/QgZmZs/l0SGYNJbQXL1yY="
+typstDeps = []
+description = "A html template developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/itemplate"
+
 [itemplate."0.1.5"]
 url = "https://packages.typst.org/preview/itemplate-0.1.5.tar.gz"
 hash = "sha256-vOwtu3QIdSvFi8m0R6yvmQ93TGtzkFfJ/Nqidy/X6O8="
@@ -23683,6 +24686,23 @@ license = [
 ]
 homepage = "https://github.com/mike-unk/jastylest-zh.git"
 
+[jiangcai-jufe-master-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/jiangcai-jufe-master-thesis-0.1.0.tar.gz"
+hash = "sha256-PAJgUR6vO2j0XmXZfVTFYs1+RytLd+JHk2qTJ99Yt/w="
+typstDeps = [
+    "cuti_0_4_0",
+    "itemize_0_2_0",
+    "kouhu_0_2_0",
+    "numblex_0_2_0",
+    "pointless-size_0_1_3",
+    "rexllent_0_4_1",
+]
+description = "江西财经大学硕士论文模板，jiangcai-jufe-master-thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MaxforCherubim/Jufe-master-thesis-Typst-template"
+
 [jiexi."0.1.0"]
 url = "https://packages.typst.org/preview/jiexi-0.1.0.tar.gz"
 hash = "sha256-mUB6Xqe0nbSq7xYz6OWpvotNMNF9cPomXhg33V3zFGo="
@@ -23693,6 +24713,19 @@ license = [
 ]
 homepage = "https://github.com/Void-Skeleton/jiexi"
 
+[jilid."0.2.0"]
+url = "https://packages.typst.org/preview/jilid-0.2.0.tar.gz"
+hash = "sha256-V1e5EQE3x+wZJJBE1jI7k1HYnUp28nW/tbmTst+VvPk="
+typstDeps = [
+    "zebraw_0_6_3",
+]
+description = "Report, proposal, and thesis template for Indonesian universities"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/shuretokki/jilid"
+
 [jilid."0.1.0"]
 url = "https://packages.typst.org/preview/jilid-0.1.0.tar.gz"
 hash = "sha256-Azx5xwjcKzG4Ea7CvO8wtgGiUqE79xLI/tj4ASeCbWU="
@@ -24039,6 +25072,26 @@ license = [
     "MIT",
 ]
 
+[jxl-loader."0.5.1"]
+url = "https://packages.typst.org/preview/jxl-loader-0.5.1.tar.gz"
+hash = "sha256-Y0voTjojXOXwTtNrnAfH/S9lOj7BvkTPG/X3Ecal4no="
+typstDeps = []
+description = "JPEG XL (JXL) decoder and loader"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/frabera/jxltypst"
+
+[jxl-loader."0.5.0"]
+url = "https://packages.typst.org/preview/jxl-loader-0.5.0.tar.gz"
+hash = "sha256-9xITC4phn7Clb4NMTPGQ3XBU4x2adLnoiTvFG66R990="
+typstDeps = []
+description = "JPEG XL (JXL) decoder and loader"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/frabera/jxltypst"
+
 [jxl-loader."0.4.0"]
 url = "https://packages.typst.org/preview/jxl-loader-0.4.0.tar.gz"
 hash = "sha256-4qF3mIGLWfz4Ij/bcrLkH1DVUgvMpGkmNMIQ1sIwE7A="
@@ -24109,6 +25162,18 @@ license = [
 ]
 homepage = "https://github.com/derekchai/typst-karnaugh-map"
 
+[kalt."0.1.1"]
+url = "https://packages.typst.org/preview/kalt-0.1.1.tar.gz"
+hash = "sha256-zlQDCOdSsAVG4/pIrkhdg5dkvvQR/QSmjexHnkP26VA="
+typstDeps = [
+    "sertyp_0_1_5",
+]
+description = "nested equation evaluation without limits"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uhrendoktor/kalt"
+
 [kalt."0.1.0"]
 url = "https://packages.typst.org/preview/kalt-0.1.0.tar.gz"
 hash = "sha256-iRJWxyCJk3A9rE+O8wHI57k3qJYgDWTNs1Q5o0N1la0="
@@ -24121,6 +25186,16 @@ license = [
 ]
 homepage = "https://github.com/Uhrendoktor/kalt"
 
+[kamk-thesis."0.0.2"]
+url = "https://packages.typst.org/preview/kamk-thesis-0.0.2.tar.gz"
+hash = "sha256-jgq0y/JaofpLZ+5yVPg9q4g2LCr/x+9vtQ8rdWfb7d4="
+typstDeps = []
+description = "Thesis for Kajaani University of Applied Sciences (KAMK"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/sourander/kamk-thesis-typst"
+
 [kamk-thesis."0.0.1"]
 url = "https://packages.typst.org/preview/kamk-thesis-0.0.1.tar.gz"
 hash = "sha256-/eJkgrN+V/UcJqHRgOC8+z9BYpYHkahdEG2x//c4Zyk="
@@ -24255,6 +25330,16 @@ license = [
 ]
 homepage = "https://github.com/williambdean/keepsake"
 
+[keisen."0.1.0"]
+url = "https://packages.typst.org/preview/keisen-0.1.0.tar.gz"
+hash = "sha256-wIzbuVJ5bHhfCS+2x/I4KogD4Zm9Oj/lH2FKlHJoUzU="
+typstDeps = []
+description = "Create elegant display tables from tabular data"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/keisen"
+
 [keyle."0.4.0"]
 url = "https://packages.typst.org/preview/keyle-0.4.0.tar.gz"
 hash = "sha256-K8chDewNytta/ogD+ymBIuBPGZQ3RfxiZCIP5xY90t4="
@@ -24342,6 +25427,16 @@ license = [
     "MIT",
 ]
 
+[kinetic-kit."0.2.1"]
+url = "https://packages.typst.org/preview/kinetic-kit-0.2.1.tar.gz"
+hash = "sha256-USSW7JREvOjir3Thigszgwg8Bzk/pqLCHSRsARj12t0="
+typstDeps = []
+description = "Doctoral thesis published through KIT Scientific Publishing"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ll-nick/kinetic-kit"
+
 [kinetic-kit."0.1.1"]
 url = "https://packages.typst.org/preview/kinetic-kit-0.1.1.tar.gz"
 hash = "sha256-GxJubl3zVF+Pm6i5zZPlYcQ4WRHc+0Ih/qwjhP9HbJU="
@@ -24829,6 +25924,31 @@ license = [
 ]
 homepage = "https://github.com/lace-wing/lacy-ubc-math-project"
 
+[lagom-eit-lth."0.1.0"]
+url = "https://packages.typst.org/preview/lagom-eit-lth-0.1.0.tar.gz"
+hash = "sha256-MtRXukVQ6m92nQo23PN6qyOy6p7+0Buf/G+oSOuhJhs="
+typstDeps = [
+    "droplet_0_3_1",
+    "gantty_0_5_1",
+    "wordometer_0_1_6",
+]
+description = "Unofficial thesis for degree projects at Electrical and information technology at Lund University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/EkholmCodes/novel-eit-lth-typst"
+
+[lambda."0.1.1"]
+url = "https://packages.typst.org/preview/lambda-0.1.1.tar.gz"
+hash = "sha256-xOdRZ8EYnrL0lKyFfWEAAHt0t4umM4O9JuLCy/wgm2E="
+typstDeps = [
+    "abbr_0_3_1",
+]
+description = "A clean two-column scientific thesis and article template with an optional cover page, title block, abstract, and table of contents"
+license = [
+    "MIT",
+]
+
 [lambda."0.1.0"]
 url = "https://packages.typst.org/preview/lambda-0.1.0.tar.gz"
 hash = "sha256-jBcn3HIFsa8b3YVMGW1OZntkYkk8q0z6Znv0OmPbik8="
@@ -25118,6 +26238,36 @@ license = [
 ]
 homepage = "https://github.com/jorgexbeta/latexlike-report.git"
 
+[latexy-book."0.0.4"]
+url = "https://packages.typst.org/preview/latexy-book-0.0.4.tar.gz"
+hash = "sha256-uDBgpupqRIOvt4fDejw/mX45/rEL9Swpb6UNBG2cBQg="
+typstDeps = []
+description = "A LaTeX-style book template: part/chapter/section structure, frontmatter/mainmatter/appendix/backmatter, theorem environments, subfigures, and citations"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/maobin-xu/latexy-book"
+
+[latexy-book."0.0.3"]
+url = "https://packages.typst.org/preview/latexy-book-0.0.3.tar.gz"
+hash = "sha256-EHfhHbUMdoH8KneCYeDSdQ1tPkxfDWLDANAZ7pxAh+g="
+typstDeps = []
+description = "A LaTeX-style book template: part/chapter/section structure, frontmatter/mainmatter/appendix/backmatter, theorem environments, subfigures, and citations"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/maobin-xu/latexy-book"
+
+[latexy-book."0.0.2"]
+url = "https://packages.typst.org/preview/latexy-book-0.0.2.tar.gz"
+hash = "sha256-oYxNfAxS24+p5m4D6FjsqNxOooAMpB2YPNdJUTbbkpQ="
+typstDeps = []
+description = "A LaTeX-style book template: part/chapter/section structure, frontmatter/mainmatter/appendix/backmatter, theorem environments, subfigures, and citations"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/maobin-xu/latexy-book"
+
 [latexy-book."0.0.1"]
 url = "https://packages.typst.org/preview/latexy-book-0.0.1.tar.gz"
 hash = "sha256-BmDzuxryIFVOc4UweLOWuIo7jGEz2mPVxAyGX2TwYQ8="
@@ -25417,6 +26567,15 @@ license = [
 ]
 homepage = "https://github.com/LordBlacky/leonux"
 
+[letmeout."0.1.0"]
+url = "https://packages.typst.org/preview/letmeout-0.1.0.tar.gz"
+hash = "sha256-Q2WU6xv7Qq6N5INEs8LC7WlHYYiLn5bp4HBDb4c0+0A="
+typstDeps = []
+description = "Bridges document layouts to HTML while preserving paged output"
+license = [
+    "MIT",
+]
+
 [lets-go."0.1.0"]
 url = "https://packages.typst.org/preview/lets-go-0.1.0.tar.gz"
 hash = "sha256-j2s/szII6HdC5v2fU/GLIetLkm2+ftuT6EIP3Vy0u+Y="
@@ -25926,6 +27085,21 @@ license = [
     "MIT",
 ]
 
+[longops."0.2.1"]
+url = "https://packages.typst.org/preview/longops-0.2.1.tar.gz"
+hash = "sha256-5aT1H0+5eoa2qaPCrP3HKoHmP9wtC2ccSiy/pehxNJY="
+typstDeps = [
+    "cetz_0_4_2",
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
 [longops."0.2.0"]
 url = "https://packages.typst.org/preview/longops-0.2.0.tar.gz"
 hash = "sha256-AWVcdjJ1qfLmwRiWzU/Y0fjkArr1VkX12aSO+lIgXgU="
@@ -26028,6 +27202,36 @@ license = [
 ]
 homepage = "https://github.com/andreasKroepelin/lovelace"
 
+[ls3-uni-stuttgart-dissertation."0.1.0"]
+url = "https://packages.typst.org/preview/ls3-uni-stuttgart-dissertation-0.1.0.tar.gz"
+hash = "sha256-9FoA4qOraHZbtK/IEEWpp2Kmn69Pjf8BUs2Xwd69uoM="
+typstDeps = [
+    "abbr_0_3_1",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+]
+description = "Doctoral dissertation at LS3, University of Stuttgart, as A4 manuscript or A5 print"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/LS3-university-of-stuttgart/ls3-typst-templates-public"
+
+[ls3-uni-stuttgart-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/ls3-uni-stuttgart-thesis-0.1.0.tar.gz"
+hash = "sha256-+8QnMMcIMFvUaG2e0k44BM2lQaiEwd8aaPGIIo5qK3M="
+typstDeps = [
+    "abbr_0_3_1",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+]
+description = "Bachelor's or master's thesis at LS3, University of Stuttgart"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/LS3-university-of-stuttgart/ls3-typst-templates-public"
+
 [lucide."0.1.0"]
 url = "https://packages.typst.org/preview/lucide-0.1.0.tar.gz"
 hash = "sha256-Fs1wvkkDr6iYZrwOFcJI+J/vEv05SqM8e5YgdGqPez8="
@@ -26277,6 +27481,16 @@ license = [
 ]
 homepage = "https://github.com/NanamiNakano/typst-mahou-cv"
 
+[malos-book-style."1.0.1"]
+url = "https://packages.typst.org/preview/malos-book-style-1.0.1.tar.gz"
+hash = "sha256-1CHsGAb1iek5ErVTMSt2o/tf95wPeXg6lIOA0XfT3p8="
+typstDeps = []
+description = "A book template based on Malo's Presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MDLC01/malos-book-style"
+
 [malos-book-style."1.0.0"]
 url = "https://packages.typst.org/preview/malos-book-style-1.0.0.tar.gz"
 hash = "sha256-zvDIJuhtHJOhQleTEyO01/AV/zdt+4oKz7nObjI2e44="
@@ -26683,6 +27897,16 @@ license = [
 ]
 homepage = "https://github.com/senaalem/ISMIN_reports_template"
 
+[maquette."0.2.0"]
+url = "https://packages.typst.org/preview/maquette-0.2.0.tar.gz"
+hash = "sha256-HAQBjVIJG8dARb9YHOJxSDjy4MlKoHhVqcc6JSaJCUs="
+typstDeps = []
+description = "Render 3D models (PLY, STL, OBJ) as SVG or PNG images"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bernsteining/maquette"
+
 [maquette."0.1.3"]
 url = "https://packages.typst.org/preview/maquette-0.1.3.tar.gz"
 hash = "sha256-clDkF011l2KyOGnuaWCi3p4cGHlZktiLkkC18XKCDJw="
@@ -26722,6 +27946,26 @@ license = [
     "MIT",
 ]
 
+[maquette-gltf."0.1.0"]
+url = "https://packages.typst.org/preview/maquette-gltf-0.1.0.tar.gz"
+hash = "sha256-+ePHHWo7YeNEcGFEJLLBxTmaFWpS6pZxLTElRSyI3dY="
+typstDeps = []
+description = "Render glTF 2.0 assets (.gltf / .glb) as raster images"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bernsteining/maquette/tree/master/crates/maquette-gltf"
+
+[maquette-scad."0.1.0"]
+url = "https://packages.typst.org/preview/maquette-scad-0.1.0.tar.gz"
+hash = "sha256-dgtp542cnQOTOv5lVyyWZ8zUyJu7XhiwLw7fj+V+3Ds="
+typstDeps = []
+description = "Render OpenSCAD (.scad) models"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/bernsteining/maquette/tree/master/crates/maquette-scad"
+
 [marge."0.1.0"]
 url = "https://packages.typst.org/preview/marge-0.1.0.tar.gz"
 hash = "sha256-Vasq7cVjsSXn4xoqTN0gly+i5bZZV6bxOAjFVqkaQ2E="
@@ -26862,6 +28106,16 @@ license = [
 ]
 homepage = "https://github.com/krisjdev/university-of-lincoln-thesis"
 
+[marius-dhbw-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/marius-dhbw-thesis-0.2.0.tar.gz"
+hash = "sha256-h44gI7uNUGZSyFF/0dXkUx4FUAn2U434MJRMjLvkSBM="
+typstDeps = []
+description = "A configurable template for academic theses at DHBW"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mariusschermann/marius-dhbw-thesis"
+
 [marius-dhbw-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/marius-dhbw-thesis-0.1.0.tar.gz"
 hash = "sha256-cwcV7kRhyqYupKUzLkz3hMDGGIyBz7J1ubAGcN+TSRg="
@@ -26929,6 +28183,18 @@ license = [
 ]
 homepage = "https://github.com/Th3o4oR/master-piece-ntnu"
 
+[mastermind."0.3.0"]
+url = "https://packages.typst.org/preview/mastermind-0.3.0.tar.gz"
+hash = "sha256-2kl0KQAFFqjgiC4wio+qdlLB7bX2X3bafpnI0bvTCc0="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw UML class diagrams"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://gitlab.com/zani.manuel328/mastermind"
+
 [mastermind."0.2.1"]
 url = "https://packages.typst.org/preview/mastermind-0.2.1.tar.gz"
 hash = "sha256-O/89T5un7WSCHkFZ+6It9I6yj70wx2YxCFmxmCjhIcI="
@@ -27042,6 +28308,20 @@ license = [
 ]
 homepage = "https://github.com/OptimisticPeach/matset"
 
+[may."0.1.3"]
+url = "https://packages.typst.org/preview/may-0.1.3.tar.gz"
+hash = "sha256-nWeOOwxR6td06voX4qZPDTpyg4JB79pXSfA2GM/cJsE="
+typstDeps = [
+    "physica_0_9_8",
+    "touying_0_8_0",
+    "wrap-it_0_1_1",
+]
+description = "A simple and elegant document template for multiple daily tasks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Carlos-Mero/may"
+
 [may."0.1.2"]
 url = "https://packages.typst.org/preview/may-0.1.2.tar.gz"
 hash = "sha256-MSHRR3jBjQ36KDpQ6FRT2s47RZHcOIFnlgQPWD+PDmc="
@@ -27417,6 +28697,16 @@ license = [
 ]
 homepage = "https://git.filmroellchen.eu/filmroellchen/medieval-resume"
 
+[meliora."0.1.0"]
+url = "https://packages.typst.org/preview/meliora-0.1.0.tar.gz"
+hash = "sha256-lKLSkE4ZDhklMaop8s3KdIWqYOgJm/YkpazoQ6v8bjo="
+typstDeps = []
+description = "Student essays in MLA style"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/haydn/meliora"
+
 [melt."0.2.0"]
 url = "https://packages.typst.org/preview/melt-0.2.0.tar.gz"
 hash = "sha256-xoC5D0zz4H05+B6UXIyCBgrp7O5vyU13mNYT6y6Qe7o="
@@ -27481,6 +28771,18 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/mephistypsteles"
 
+[meppp."0.2.3"]
+url = "https://packages.typst.org/preview/meppp-0.2.3.tar.gz"
+hash = "sha256-iaDNZxSUpQ60ELnllClXNY9gV9V9HACwdRFMZOPGrpI="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "Template for modern physics experiment reports at the Physics School of PKU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/meppp"
+
 [meppp."0.2.2"]
 url = "https://packages.typst.org/preview/meppp-0.2.2.tar.gz"
 hash = "sha256-h0oBRPVrcxz9ByQUnNmAOVpBuZYvbvia2s7D1KuP2YM="
@@ -27566,6 +28868,28 @@ license = [
 ]
 homepage = "https://github.com/davidculemann/typst-templates"
 
+[merman."0.5.0"]
+url = "https://packages.typst.org/preview/merman-0.5.0.tar.gz"
+hash = "sha256-Sl7tVTSincgheBiJAxv4vhKngVId1rNZI+nRLgeEQ/4="
+typstDeps = []
+description = "Render Mermaid diagrams as SVG"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Latias94/merman"
+
+[merman."0.4.0"]
+url = "https://packages.typst.org/preview/merman-0.4.0.tar.gz"
+hash = "sha256-OMAskUEpK2UssmwsGJP/4YJg/7e018tnekiYB5XMqfA="
+typstDeps = []
+description = "Render Mermaid diagrams as SVG"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Latias94/merman"
+
 [merman."0.3.0"]
 url = "https://packages.typst.org/preview/merman-0.3.0.tar.gz"
 hash = "sha256-RQy8fyAPGgmtP+SCPv5w5j8no3dxKciUYqlyXTnw6h4="
@@ -27659,6 +28983,18 @@ license = [
 ]
 homepage = "https://github.com/digiefel/mesa"
 
+[meshpad."0.1.2"]
+url = "https://packages.typst.org/preview/meshpad-0.1.2.tar.gz"
+hash = "sha256-AaNa1rO+HBrEMWqZW7HRoxAhRjwOLKyMfqu39lzHCJM="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Configurable grid backgrounds for printable worksheets: square, ruled and dot grids, with darker major lines every N steps, with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/meshpad"
+
 [meshpad."0.1.1"]
 url = "https://packages.typst.org/preview/meshpad-0.1.1.tar.gz"
 hash = "sha256-UJQGPYU8xSF0aSYDrpNrJPeUYxrWNh7NDHwBOCCTzCM="
@@ -28717,6 +30053,32 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/mitex"
 
+[mkuipers-ulusofona."0.3.3"]
+url = "https://packages.typst.org/preview/mkuipers-ulusofona-0.3.3.tar.gz"
+hash = "sha256-IvBfeXos9sO5FglaTEVQLBCenX+oMyyKh4ATxJYfgq8="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "fletcher_0_5_8",
+]
+description = "Thesis, dissertation, or lab report at Universidade Lusófona"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MartijnKuipers/typst-ulusofona"
+
+[mkuipers-ulusofona."0.3.0"]
+url = "https://packages.typst.org/preview/mkuipers-ulusofona-0.3.0.tar.gz"
+hash = "sha256-3yPF6bHG48t68FM4neYDL2jeMkFWTeCMFdoRoHs4PWA="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "fletcher_0_5_8",
+]
+description = "Thesis, dissertation, or lab report at Universidade Lusófona"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MartijnKuipers/typst-ulusofona"
+
 [mkuipers-ulusofona."0.1.0"]
 url = "https://packages.typst.org/preview/mkuipers-ulusofona-0.1.0.tar.gz"
 hash = "sha256-86STUsFnaprzy+cc1i7XKjGJdsq3pSzA019/0DeVpfI="
@@ -28770,6 +30132,15 @@ license = [
 ]
 homepage = "https://github.com/HSGamer/typst-mmdr"
 
+[mms-templates."0.1.0"]
+url = "https://packages.typst.org/preview/mms-templates-0.1.0.tar.gz"
+hash = "sha256-caEQ+/vCWS+d0PYzRVCKVjb9LHtsGOFZYxXZBln2DbM="
+typstDeps = []
+description = "A set of technical templates for Monash Motorsport"
+license = [
+    "MIT",
+]
+
 [modern-acad-cv."0.1.5"]
 url = "https://packages.typst.org/preview/modern-acad-cv-0.1.5.tar.gz"
 hash = "sha256-DXEVA2NnyNOD/mQKSVDudK7dYY9KWygDMoNK1I6hGVA="
@@ -29787,6 +31158,50 @@ license = [
 ]
 homepage = "https://github.com/bulgogipedas/modern-jakarta-cv"
 
+[modern-jnu-lab-report."0.1.0"]
+url = "https://packages.typst.org/preview/modern-jnu-lab-report-0.1.0.tar.gz"
+hash = "sha256-3V6NBX1LqZROkPLpDGBQTsYqJeh3Wbkh2eHzsaQw6c4="
+typstDeps = []
+description = "Jinan University undergraduate lab report"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lencelg/modern-jnu-lab-report"
+
+[modern-jnu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-jnu-thesis-0.1.0.tar.gz"
+hash = "sha256-1kZecwCm5W36ym/p9sMzd4oSHRcjJFZY8lop19SSR6w="
+typstDeps = []
+description = "Undergraduate thesis and research report for Jinan University"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/lencelg/typst4JnuBachelor"
+
+[modern-jsu-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-jsu-thesis-0.1.1.tar.gz"
+hash = "sha256-LnxzBRPgDc/p4WuYRbubNnBtBO4ZvQYbB9MVHACn5l0="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "江苏大学学位论文模板（Jiangsu University Thesis Template）"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/han0126/modern-jsu-thesis"
+
+[modern-jsu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-jsu-thesis-0.1.0.tar.gz"
+hash = "sha256-m2IzlognF30+CqD49/TcUAb9eZLvg2OQif5gUuuGA70="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "江苏大学学位论文模板（Jiangsu University Thesis Template）"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/han0126/modern-jsu-thesis"
+
 [modern-mailmerge."0.1.0"]
 url = "https://packages.typst.org/preview/modern-mailmerge-0.1.0.tar.gz"
 hash = "sha256-DkLoPAZ4hk16MJi1/gv+mD2ED4tXnhxrKsEPElpDHGM="
@@ -30425,6 +31840,32 @@ license = [
 ]
 homepage = "https://github.com/StellarLane/modern-sjtu-report"
 
+[modern-sjtu-thesis."0.6.2"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.6.2.tar.gz"
+hash = "sha256-+WMBVjfW3HQCKkqsGpzw77kHZVeezMa/8VVHWoUBKNI="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "fletcher_0_5_8",
+    "i-figured_0_2_4",
+    "itemize_0_2_0",
+    "lilaq_0_6_0",
+    "lovelace_0_3_1",
+    "numbly_0_1_0",
+    "quan_0_2_2",
+    "suiji_0_5_1",
+    "theorion_0_6_0",
+    "unichar_0_4_1",
+    "unify_0_8_1",
+    "wordometer_0_1_6",
+]
+description = "上海交通大学学位论文模板。Shanghai Jiao Tong University Thesis Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sjtug/modern-sjtu-thesis"
+
 [modern-sjtu-thesis."0.6.1"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.6.1.tar.gz"
 hash = "sha256-SQdXqSrT7FAXicwPnfy/m7KHJuBRlnBItJBmzK9XEl0="
@@ -31315,6 +32756,23 @@ license = [
 ]
 homepage = "https://github.com/ttOwwA/ts-upc-thesis-typst"
 
+[modern-usp-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-usp-thesis-0.1.0.tar.gz"
+hash = "sha256-rh0AQHyhwDq486dZhMvveXWpDTO4xvofScSbK44ozDo="
+typstDeps = [
+    "ctheorems_2_0_0",
+    "drafting_0_2_2",
+    "subpar_0_2_2",
+    "unify_0_8_1",
+]
+description = "Theses and dissertations at the University of São Paulo"
+license = [
+    "MIT",
+    "MIT-0",
+    "CC-BY-SA-3.0",
+]
+homepage = "https://github.com/andrader/usp-thesis-typst-template"
+
 [modern-ustc-proposal."0.0.1"]
 url = "https://packages.typst.org/preview/modern-ustc-proposal-0.0.1.tar.gz"
 hash = "sha256-T8Ww9uol1majaqFX1maCoEyakAse5lOX74dagYyihWU="
@@ -31752,6 +33210,15 @@ license = [
 ]
 homepage = "https://github.com/pavelzw/moderner-cv"
 
+[modernpro-coverletter."1.0.3"]
+url = "https://packages.typst.org/preview/modernpro-coverletter-1.0.3.tar.gz"
+hash = "sha256-sfBiEyxt+D5/P2fFFPH8mE4o1vKucAo2jvzCIl4YgUU="
+typstDeps = []
+description = "A clean, modern cover letter and statement template for academic and professional applications"
+license = [
+    "MIT",
+]
+
 [modernpro-coverletter."1.0.2"]
 url = "https://packages.typst.org/preview/modernpro-coverletter-1.0.2.tar.gz"
 hash = "sha256-NqigM5hjtOacUexjGIakoaLS+30PcIXt0LjKaPtHQlA="
@@ -31871,6 +33338,15 @@ license = [
 ]
 homepage = "https://github.com/jxpeng98/typst-coverletter"
 
+[modernpro-cv."2.1.2"]
+url = "https://packages.typst.org/preview/modernpro-cv-2.1.2.tar.gz"
+hash = "sha256-EeYscdL8o2lVpkF7cA3DfmuUvFjmXXfTUIq4ojfrnqg="
+typstDeps = []
+description = "A clean, modern CV template for academic and professional applications"
+license = [
+    "MIT",
+]
+
 [modernpro-cv."2.1.1"]
 url = "https://packages.typst.org/preview/modernpro-cv-2.1.1.tar.gz"
 hash = "sha256-ZMv64sV/3PDku9iXid0SYle/JOrKEcHkJCvd5Iyv8U8="
@@ -32121,6 +33597,18 @@ license = [
 ]
 homepage = "https://github.com/rice8y/molchemist"
 
+[molfig."0.1.6"]
+url = "https://packages.typst.org/preview/molfig-0.1.6.tar.gz"
+hash = "sha256-l2mEZMGjgAMK9FhjdffL4I4Yf8PdJStPmdlZesLJesc="
+typstDeps = [
+    "maquette_0_2_0",
+]
+description = "Render molecular structures through maquette"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molfig"
+
 [molfig."0.1.5"]
 url = "https://packages.typst.org/preview/molfig-0.1.5.tar.gz"
 hash = "sha256-kq09NgZqq+EsjEGtjxzCWv6bv2+UVwYnajCnDRwV7Ds="
@@ -32225,6 +33713,16 @@ license = [
 ]
 homepage = "https://github.com/harshkaso/monofolio"
 
+[monthweave."0.1.0"]
+url = "https://packages.typst.org/preview/monthweave-0.1.0.tar.gz"
+hash = "sha256-ElWVE+RSVx6/7RD7UyYh/vJThWXF/aYLJp1eTCQmGCI="
+typstDeps = []
+description = "Build printable month and year calendar layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mateopedersen/monthweave"
+
 [moodular."0.1.0"]
 url = "https://packages.typst.org/preview/moodular-0.1.0.tar.gz"
 hash = "sha256-DdYByRv7l7idU6PCXSjmfwr/yVlZYn/U8yvLIE1Q470="
@@ -32289,6 +33787,23 @@ license = [
 ]
 homepage = "https://github.com/dogeystamp/mousse-notes"
 
+[moustaches."0.1.3"]
+url = "https://packages.typst.org/preview/moustaches-0.1.3.tar.gz"
+hash = "sha256-hpRlRDP/D8wulLb4bWtdbs/AzyDNL7L3VXNrtIaQPsM="
+typstDeps = [
+    "cetz_0_5_2",
+    "cetz-plot_0_1_4",
+    "codly_1_3_0",
+    "fletcher_0_5_8",
+    "tidy_0_4_3",
+    "tiptoe_0_4_0",
+]
+description = "Statistiques françaises (tableaux et diagrammes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Akilon27/moustaches"
+
 [moustaches."0.1.2"]
 url = "https://packages.typst.org/preview/moustaches-0.1.2.tar.gz"
 hash = "sha256-WvNghzAeM5W5fxcK8A0IfWSCzmm/DRn6fs0egnAlPz8="
@@ -32766,6 +34281,21 @@ license = [
 ]
 homepage = "https://github.com/Haouo/NCKU-Thesis-Typst"
 
+[neat-book."0.1.0"]
+url = "https://packages.typst.org/preview/neat-book-0.1.0.tar.gz"
+hash = "sha256-G+O/cWkVZWm4WSHCDYtHQlvPnldAXNdyFgzS8BBuJqA="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "theorion_0_6_0",
+]
+description = "Elegant multilingual books with framed theorems"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xiong-ZH-zq/neat-book"
+
 [neat-cv."1.2.0"]
 url = "https://packages.typst.org/preview/neat-cv-1.2.0.tar.gz"
 hash = "sha256-MHUVLi5duTeGJjC/Ur8D1sjU6Y60nHrDDIDnOkOEYYM="
@@ -33091,6 +34621,16 @@ license = [
     "MIT",
 ]
 
+[newt."0.1.0"]
+url = "https://packages.typst.org/preview/newt-0.1.0.tar.gz"
+hash = "sha256-xRUjC2sWxAc4dQhKScWclFlnaqOHNnA0cQG9Uf2tVnQ="
+typstDeps = []
+description = "Simple number and unit typesetting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kanagrou/newt"
+
 [nexus-tools."0.3.0"]
 url = "https://packages.typst.org/preview/nexus-tools-0.3.0.tar.gz"
 hash = "sha256-LC+4IEAfTwkBcyIjRft3ix8qKHgm/WAMAdItsziMZ2o="
@@ -33121,6 +34661,16 @@ license = [
 ]
 homepage = "https://github.com/mayconfmelo/nexus-tools"
 
+[nibart."0.3.0"]
+url = "https://packages.typst.org/preview/nibart-0.3.0.tar.gz"
+hash = "sha256-lPFtzb3vZ+Voo9fOYzuepGDWzMFrC2WqEDyD4h8S3U8="
+typstDeps = []
+description = "Calligraphy and ornament: Hobby paths, broad/pointed/variable pens, knots and Celtic interlace, calligraphic braces, path surgery (Rust/WASM plugin"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/nibart"
+
 [nidaros-ntnu-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/nidaros-ntnu-thesis-0.1.0.tar.gz"
 hash = "sha256-90fy/E1JclyGdfcSIJ0/MjCrlVN/Uq/SufuCn1XVjvY="
@@ -33259,6 +34809,42 @@ license = [
 ]
 homepage = "https://github.com/eiglss/nomos"
 
+[non-boring-notes."0.3.0"]
+url = "https://packages.typst.org/preview/non-boring-notes-0.3.0.tar.gz"
+hash = "sha256-QdT1CfgGNJMP8DmaaXXcCOIWiKYz5mA70vf8YA0a6Ac="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "ctheorems_2_0_0",
+    "fletcher_0_5_8",
+    "showybox_2_0_4",
+    "unify_0_8_1",
+]
+description = "Modular and colorful papers, reports, and notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aruzdh/non-boring-notes"
+
+[non-boring-notes."0.2.0"]
+url = "https://packages.typst.org/preview/non-boring-notes-0.2.0.tar.gz"
+hash = "sha256-rdsIpSP9BMSKrsjjMeUI/hO57m+I0RuaonTDC1V/sp0="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "ctheorems_2_0_0",
+    "fletcher_0_5_8",
+    "showybox_2_0_4",
+    "unify_0_8_1",
+]
+description = "Modular and colorful papers, reports, and notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aruzdh/non-boring-notes"
+
 [non-boring-notes."0.1.1"]
 url = "https://packages.typst.org/preview/non-boring-notes-0.1.1.tar.gz"
 hash = "sha256-/7W/fV8C5L8LErQ+9Zpqm3ZYSME60jZ428AAHBewNKo="
@@ -33831,6 +35417,19 @@ license = [
 ]
 homepage = "https://github.com/flaribbit/numbly"
 
+[numera."0.1.0"]
+url = "https://packages.typst.org/preview/numera-0.1.0.tar.gz"
+hash = "sha256-u1L/hVVfGxfUyMAi2DR1W4m8mJ1k1T+T2Ic6xAxCZrM="
+typstDeps = [
+    "equate_0_3_3",
+    "tidy_0_4_3",
+]
+description = "Per-chapter figure and equation numbering, subfigure numbering, numbering functions that can render differently for references, equate package compatibility"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/mohe2015/numera"
+
 [numera."0.0.1"]
 url = "https://packages.typst.org/preview/numera-0.0.1.tar.gz"
 hash = "sha256-B48n1jj65weykBAPBSmqmkqs6CguV3ZapB1HwpWJS7U="
@@ -34128,6 +35727,19 @@ license = [
 ]
 homepage = "https://github.com/atzlt/obelisk-template"
 
+[obsidius."0.2.0"]
+url = "https://packages.typst.org/preview/obsidius-0.2.0.tar.gz"
+hash = "sha256-gqNnjp4YcWFbUTLIRkXbtyI2TNAddA4Pe2NLQ7gehk0="
+typstDeps = [
+    "cheq_0_2_2",
+    "cheq_0_4_0",
+]
+description = "Modern template for study notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/l0drex/obsidius"
+
 [obsidius."0.1.1"]
 url = "https://packages.typst.org/preview/obsidius-0.1.1.tar.gz"
 hash = "sha256-+kc5cNaQMYbvMlnk7uROWS4bDMkHEiCPQsWOlzjJqXA="
@@ -34173,6 +35785,16 @@ license = [
 ]
 homepage = "https://github.com/0x6b/typst-octique"
 
+[october."1.1.0"]
+url = "https://packages.typst.org/preview/october-1.1.0.tar.gz"
+hash = "sha256-QzJnNPvyDiGO9uTNwr3LrxFo3UYhVmM6AfQArxPksHw="
+typstDeps = []
+description = "Simple printable year calendar"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/extua/october"
+
 [october."1.0.1"]
 url = "https://packages.typst.org/preview/october-1.0.1.tar.gz"
 hash = "sha256-K8QcZf0V39rDdc/7qPe8oJHC5AnwiwhxDSlKUkus810="
@@ -35123,6 +36745,16 @@ license = [
 ]
 homepage = "https://github.com/xkevio/parcio-typst/"
 
+[pardioid."0.1.0"]
+url = "https://packages.typst.org/preview/pardioid-0.1.0.tar.gz"
+hash = "sha256-4fNl/7FkyOtvvCSQbcWrSVdd+hvXAq+dUEN0ol7SM4M="
+typstDeps = []
+description = "Draw on canvas using parametric curves"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DevlinNul/pardioid"
+
 [pariman."0.2.3"]
 url = "https://packages.typst.org/preview/pariman-0.2.3.tar.gz"
 hash = "sha256-2+vRQTIyZasUYc7T1vhfL2IsjsMCLLa9BiuwgUquBig="
@@ -35370,6 +37002,18 @@ license = [
 ]
 homepage = "https://github.com/QuadnucYard/pavemat"
 
+[payqr-swiss."0.6.0"]
+url = "https://packages.typst.org/preview/payqr-swiss-0.6.0.tar.gz"
+hash = "sha256-jwD2nE+O2x24oEvYAXn4cpN9QY649Awt5KkaXh9qfV4="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "A Swiss QR bill generator for Typst"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
+
 [payqr-swiss."0.5.0"]
 url = "https://packages.typst.org/preview/payqr-swiss-0.5.0.tar.gz"
 hash = "sha256-Qf2EBpJkmxob7HMPTSDkHT4O3soxFVUTxjWf+BxcwIU="
@@ -35693,6 +37337,16 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/penpo.typ"
 
+[pepentation."0.3.0"]
+url = "https://packages.typst.org/preview/pepentation-0.3.0.tar.gz"
+hash = "sha256-P2PWbzvCrYWw188wZL4LgskX+AWxRhyWV9dFzl0ufX0="
+typstDeps = []
+description = "Convenient slides for your university's presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pepengu/pepentation"
+
 [pepentation."0.2.0"]
 url = "https://packages.typst.org/preview/pepentation-0.2.0.tar.gz"
 hash = "sha256-j0PODq2U1b1MlPY4DiLwq+sGj3BCbnpuIuSLU6YU0HA="
@@ -36000,6 +37654,58 @@ license = [
 ]
 homepage = "https://github.com/jan-Kulpas/pg-thesis-unofficial"
 
+[phonokit."0.7.0"]
+url = "https://packages.typst.org/preview/phonokit-0.7.0.tar.gz"
+hash = "sha256-qU5zQGBi0tCv8WdPJaRYH1HouK25VqvaQfVOLgXFaXI="
+typstDeps = [
+    "cetz_0_5_3",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.6.1"]
+url = "https://packages.typst.org/preview/phonokit-0.6.1.tar.gz"
+hash = "sha256-+RPoX7vUE1FEJ7PWsQlcUFuUDmQ3LipvrigAeiHgROI="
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
+[phonokit."0.6.0"]
+url = "https://packages.typst.org/preview/phonokit-0.6.0.tar.gz"
+hash = "sha256-zpmtlhG0Ctt80DmEw6bOdLNnT5mNdwXLgJvdB5dV9sY="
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
+[phonokit."0.5.19"]
+url = "https://packages.typst.org/preview/phonokit-0.5.19.tar.gz"
+hash = "sha256-sIXGkVFtZmiBhVJSfrLs+kHFQBVzmz5epJ8CdF5C2IY="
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
 [phonokit."0.5.18"]
 url = "https://packages.typst.org/preview/phonokit-0.5.18.tar.gz"
 hash = "sha256-pjc8JxgNAA+9fsWAIERgW+gh8P3QsStYBHAb0AOH/dQ="
@@ -37205,6 +38911,32 @@ license = [
     "MIT",
 ]
 
+[polycv."0.2.1"]
+url = "https://packages.typst.org/preview/polycv-0.2.1.tar.gz"
+hash = "sha256-5+Xx/hVIwbbMa8j1zlCyF5l26cOhgWFQ3CewrczschQ="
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
+[polycv."0.2.0"]
+url = "https://packages.typst.org/preview/polycv-0.2.0.tar.gz"
+hash = "sha256-mT19O2JruD0gwH5p7y8GKJ3v3Usf9HwPgCMTyJV27no="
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
 [polycv."0.1.1"]
 url = "https://packages.typst.org/preview/polycv-0.1.1.tar.gz"
 hash = "sha256-r8MFS77jR9GYUT5OwmcEnFpThSXhJNWY3QMP9Rf3jxI="
@@ -37388,6 +39120,31 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-prequery"
 
+[presentate."0.3.0"]
+url = "https://packages.typst.org/preview/presentate-0.3.0.tar.gz"
+hash = "sha256-0MKELQYB/9M3uSIklps3NIMnqh0QOud3ehBmQjPxZbs="
+typstDeps = [
+    "navigator_0_1_8",
+    "oxifmt_1_0_0",
+]
+description = "Simple dynamic presentation with flexible package integration framework"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
+[presentate."0.2.7"]
+url = "https://packages.typst.org/preview/presentate-0.2.7.tar.gz"
+hash = "sha256-rN9ueKelkGaDLAJI958sYwXlB+TP/FMJ8bnl8zk1ZN4="
+typstDeps = [
+    "navigator_0_1_8",
+]
+description = "Simple dynamic presentation with flexible package integration framework"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
 [presentate."0.2.6"]
 url = "https://packages.typst.org/preview/presentate-0.2.6.tar.gz"
 hash = "sha256-cSE4OJZRBVgOuCFsX6ufkGfzoIP3rDyYGKEKepSeLek="
@@ -37548,6 +39305,36 @@ license = [
 ]
 homepage = "https://github.com/miawinter98/hdm-thesis"
 
+[primaviz."0.12.1"]
+url = "https://packages.typst.org/preview/primaviz-0.12.1.tar.gz"
+hash = "sha256-lI5RaBA6eKGRpRAHw3SZRJnLiAAaRwykw3eP/vVpjK8="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
+[primaviz."0.12.0"]
+url = "https://packages.typst.org/preview/primaviz-0.12.0.tar.gz"
+hash = "sha256-k6dUKmCnRHRTq6wyX0YuQBvhn5aEo0cwrGCl5xZGeUM="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
+[primaviz."0.11.0"]
+url = "https://packages.typst.org/preview/primaviz-0.11.0.tar.gz"
+hash = "sha256-LBv1YJGodFJwrIimzJ3mhkgwWdX1827Yp/OQasTXC/k="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
 [primaviz."0.10.0"]
 url = "https://packages.typst.org/preview/primaviz-0.10.0.tar.gz"
 hash = "sha256-vaOFqXinnvPbiYtFC6tw1pwlTUzgTqub4YXXTIO4IlE="
@@ -37753,6 +39540,30 @@ license = [
     "MIT",
 ]
 
+[proflycee-minimal."0.1.0"]
+url = "https://packages.typst.org/preview/proflycee-minimal-0.1.0.tar.gz"
+hash = "sha256-D68N6O0EKJbhsrROhFRWgRN63N0JOA9p2EZFjTFuU6k="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "French high-school maths after ProfLycee: trigonometric circle, equations, sequences, NumWorks screens, arithmetic, probability"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/amjmeyer/proflycee-minimal"
+
+[profmaquette-minimal."0.2.0"]
+url = "https://packages.typst.org/preview/profmaquette-minimal-0.2.0.tar.gz"
+hash = "sha256-4C8Wy3EUgDos7jaiAUKtGWwz4/1z9HWPmfTUoZCGSDo="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "Build exercise sheets with selectable solutions"
+license = [
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/amjmeyer/profmaquette-minimal"
+
 [profmaquette-minimal."0.1.0"]
 url = "https://packages.typst.org/preview/profmaquette-minimal-0.1.0.tar.gz"
 hash = "sha256-tPAaf/cK8DsfRLpvBAk43Jj8+cKo1ADwJleVuwprcgs="
@@ -37777,6 +39588,32 @@ license = [
 ]
 homepage = "https://github.com/Jac-Zac/project-isi-zac.git"
 
+[prometeu-thesis."1.2.1"]
+url = "https://packages.typst.org/preview/prometeu-thesis-1.2.1.tar.gz"
+hash = "sha256-6awVADb6zHowB/+rGnys5pfHy62K0fn8HA4DkUwjUWc="
+typstDeps = [
+    "glossarium_0_5_10",
+    "in-dexter_0_7_2",
+]
+description = "Thesis template for University of Minho"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chicoferreira/prometeu-thesis"
+
+[prometeu-thesis."1.2.0"]
+url = "https://packages.typst.org/preview/prometeu-thesis-1.2.0.tar.gz"
+hash = "sha256-0QjjE8+6nlupOrS62AZpyh6YqWdscwJyQDKuVvWaGvo="
+typstDeps = [
+    "glossarium_0_5_10",
+    "in-dexter_0_7_2",
+]
+description = "Thesis template for University of Minho"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chicoferreira/prometeu-thesis"
+
 [prometeu-thesis."1.1.0"]
 url = "https://packages.typst.org/preview/prometeu-thesis-1.1.0.tar.gz"
 hash = "sha256-sYe1HT+b7MljkwC8SKld8hCipM13YuuNJDxLttzb1+A="
@@ -38580,6 +40417,18 @@ license = [
 ]
 homepage = "https://github.com/gabdumal/quati_abnt"
 
+[quati-curriculum."0.1.0"]
+url = "https://packages.typst.org/preview/quati-curriculum-0.1.0.tar.gz"
+hash = "sha256-qIiW+izM5yh/rDBZUBQeiT/aPvsmSQWdiYuo73aqYDw="
+typstDeps = [
+    "iconify_0_5_3",
+]
+description = "Modern and colorful Curriculum Vitae, with icons"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/gabdumal/quati_curriculum"
+
 [quest."0.2.0"]
 url = "https://packages.typst.org/preview/quest-0.2.0.tar.gz"
 hash = "sha256-TMJqLaCC6mwmRtySX2ca0otiD38K5QGAMyz+XQTa2TU="
@@ -38814,6 +40663,18 @@ license = [
 ]
 homepage = "https://github.com/artomweb/Quick-Sip-Typst-Template"
 
+[quick-vertex."0.2.0"]
+url = "https://packages.typst.org/preview/quick-vertex-0.2.0.tar.gz"
+hash = "sha256-4+F+kdko0MxfdmQzPcPqvW1Q21wXWJ6O1h91ky4ArSY="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Feasible region plots for two-variable linear programming: bounded/unbounded regions, unique/multiple optima, level lines and gradient, with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/quick-vertex"
+
 [quick-vertex."0.1.1"]
 url = "https://packages.typst.org/preview/quick-vertex-0.1.1.tar.gz"
 hash = "sha256-2cb53ekOcuUBzimSs+w/I60KrPXG1htgPwWtSe0jXJo="
@@ -38976,6 +40837,22 @@ license = [
 ]
 homepage = "https://github.com/h-jangra/quill-assignment"
 
+[quire."0.1.0"]
+url = "https://packages.typst.org/preview/quire-0.1.0.tar.gz"
+hash = "sha256-9RjG2JpkaRWL0A39hdEFagzPcg8Bd+SLpSeHOYIoP0s="
+typstDeps = [
+    "codly_1_3_0",
+    "hydra_0_6_3",
+    "num2words_0_2_0",
+    "theorion_0_6_0",
+]
+description = "Classical books, reports and articles in EB Garamond"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/mariovagomarzal/quire"
+
 [quizforge."0.1.0"]
 url = "https://packages.typst.org/preview/quizforge-0.1.0.tar.gz"
 hash = "sha256-xCoMQkXuekmb/IbDmf51B8CCO+y4Iik6yFuA3s7lUdU="
@@ -39064,6 +40941,20 @@ license = [
 ]
 homepage = "https://github.com/An-314/ratchet"
 
+[ratsch-bmim."0.5.0"]
+url = "https://packages.typst.org/preview/ratsch-bmim-0.5.0.tar.gz"
+hash = "sha256-SFw96YGYA6EaL6zWiaUuBiGFz66WWOSqISnTXEKTcsc="
+typstDeps = [
+    "rustycure_0_2_0",
+    "theorion_0_6_0",
+    "touying_0_8_0",
+]
+description = "Template for articles/exams/exercises/flyers/labs/lectures/letters/posters/reports/slides/theses/workbooks by IACE/BMIM at UMIT TIROL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/umit-iace/typst-umit-tirol-bmim"
+
 [ratsch-bmim."0.4.1"]
 url = "https://packages.typst.org/preview/ratsch-bmim-0.4.1.tar.gz"
 hash = "sha256-dHHFhbPUmgILO4M2lz9QwsbHCKjXjGeJ/Q3iWKZnrjQ="
@@ -39114,6 +41005,16 @@ license = [
 ]
 homepage = "https://github.com/umit-iace/typst-umit-tirol-bmim"
 
+[readable-classic."0.1.0"]
+url = "https://packages.typst.org/preview/readable-classic-0.1.0.tar.gz"
+hash = "sha256-8vEjNqSA377Nso2ShTiNcy0hN3dZbSukaMTtNL3Uipc="
+typstDeps = []
+description = "Serif one-page resume with centered section headings"
+license = [
+    "MIT",
+    "MIT-0",
+]
+
 [ready-acm-dtu-ux."0.1.0"]
 url = "https://packages.typst.org/preview/ready-acm-dtu-ux-0.1.0.tar.gz"
 hash = "sha256-iBPQniPBZ3CAbBU8z8atUeLkTWuMyeYh68Fz7L6InT4="
@@ -39697,6 +41598,36 @@ license = [
 ]
 homepage = "https://github.com/ThatOneCalculator/riesketcher"
 
+[riffle."0.2.1"]
+url = "https://packages.typst.org/preview/riffle-0.2.1.tar.gz"
+hash = "sha256-9BNSyuzKSi0eMTUiZRw1a7sur2GdCBALW8XsZNUbzJA="
+typstDeps = []
+description = "Reflow content into new margins in the middle of a page"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sses7757/typst-riffle"
+
+[riffle."0.2.0"]
+url = "https://packages.typst.org/preview/riffle-0.2.0.tar.gz"
+hash = "sha256-l9B1Z+/PtXyPYPejEmB79Qhqu8W0mCR3C0xmfCph824="
+typstDeps = []
+description = "Reflow content into new margins in the middle of a page"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sses7757/typst-riffle"
+
+[riffle."0.1.0"]
+url = "https://packages.typst.org/preview/riffle-0.1.0.tar.gz"
+hash = "sha256-VuVWnVZcrDZzfW5qKSMAFnW2A4BK9jaTBC23COceWh4="
+typstDeps = []
+description = "Reflow content into new margins in the middle of a page"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sses7757/typst-riffle"
+
 [riichinator."0.1.1"]
 url = "https://packages.typst.org/preview/riichinator-0.1.1.tar.gz"
 hash = "sha256-+0oOqWaVxPv0pD8c2j1qxk1APKNxIDRkjl6+710HiG8="
@@ -40175,6 +42106,30 @@ license = [
 ]
 homepage = "https://github.com/Shumpei-Tanaka/typst-s6t5-page-bordering"
 
+[saar-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/saar-thesis-0.1.1.tar.gz"
+hash = "sha256-cvjLUPgh9Av2q7c1tikOUHiLgWkafRfUSEXiv8FHtOE="
+typstDeps = [
+    "pergamon_0_8_0",
+]
+description = "Thesis template for Saarland University"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/alanssitis/saar-thesis"
+
+[saar-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/saar-thesis-0.1.0.tar.gz"
+hash = "sha256-/yxIrQatkxv/edvIQSSTlU0YvekwkKvYhM4utTC1YQk="
+typstDeps = [
+    "pergamon_0_8_0",
+]
+description = "Thesis template for Saarland University"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/alanssitis/saar-thesis"
+
 [salsa-dip."0.1.0"]
 url = "https://packages.typst.org/preview/salsa-dip-0.1.0.tar.gz"
 hash = "sha256-C2uA6nTd5wCYZf1dzjOqQt0nfHzjs8GePLOs4LEwlQE="
@@ -40185,6 +42140,34 @@ license = [
 ]
 homepage = "https://gitlab.com/ashplasek/salsa-dip"
 
+[sang-math."1.1.1"]
+url = "https://packages.typst.org/preview/sang-math-1.1.1.tar.gz"
+hash = "sha256-s/37/GK8Z4mT3s9NYHzWLZx2GT/E2PDyeVO0AOagy74="
+typstDeps = [
+    "cades_0_3_1",
+    "cetz_0_5_2",
+    "touying_0_8_0",
+]
+description = "Bộ macro đề thi THPT chuẩn BGD 2025 (Toán, Lý, Hóa), sách chuyên đề, BBT hình học CeTZ, thư viện phiếu OMR và lớp kiểu chữ toán chuẩn LaTeX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
+[sang-math."1.1.0"]
+url = "https://packages.typst.org/preview/sang-math-1.1.0.tar.gz"
+hash = "sha256-zZ3gpJsEQcNtNvXLEiUWB/8MB0sDkyj4/FFMH9DOFVM="
+typstDeps = [
+    "cades_0_3_1",
+    "cetz_0_5_2",
+    "touying_0_8_0",
+]
+description = "Bộ macro đề thi THPT chuẩn BGD 2025 (Toán, Lý, Hóa), sách chuyên đề, BBT và hình học CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
 [sang-math."1.0.6"]
 url = "https://packages.typst.org/preview/sang-math-1.0.6.tar.gz"
 hash = "sha256-PXpXNKByRFJEcEE/lduD3BCUZvzh9oXl/AgAda1+hVE="
@@ -40455,6 +42438,16 @@ license = [
 ]
 homepage = "https://github.com/augustebaum/epfl-thesis-typst"
 
+[scholarly-tauthesis."0.24.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.24.0.tar.gz"
+hash = "sha256-/aLnvirMdWC5TImEfp5/Zf8qo+szHeI1oEJVNXnXL88="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
 [scholarly-tauthesis."0.23.1"]
 url = "https://packages.typst.org/preview/scholarly-tauthesis-0.23.1.tar.gz"
 hash = "sha256-bdDLrOa0fBQXzYDid/zP9xTiihquutL0V11rgkfLKNQ="
@@ -40926,6 +42919,20 @@ license = [
 ]
 homepage = "https://www.github.com/carlxw/screenplay-scripted"
 
+[scribbling-hm."0.1.12"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.12.tar.gz"
+hash = "sha256-F1eJIz+U2rTl4GiDqoAKMN5NlGMb9cEdhBnKqDup2WM="
+typstDeps = [
+    "datify_1_3_0",
+    "glossarium_0_5_10",
+    "zebraw_0_6_3",
+]
+description = "Unofficial thesis, report and paper template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
 [scribbling-hm."0.1.11"]
 url = "https://packages.typst.org/preview/scribbling-hm-0.1.11.tar.gz"
 hash = "sha256-2UZ0/HOcK8ha0wAxPAjeuZJqH+lZocv68W0msz9Hstc="
@@ -41504,6 +43511,19 @@ license = [
 ]
 homepage = "https://github.com/MLNW/typst-packages"
 
+[sepia-memo."0.3.0"]
+url = "https://packages.typst.org/preview/sepia-memo-0.3.0.tar.gz"
+hash = "sha256-ukNaQompsOs15TIkXjHjkqLIeeZya2B+ZJfQV72plIU="
+typstDeps = [
+    "droplet_0_3_1",
+]
+description = "Research memos with cream paper, classical typography, and torn-paper emphasis blocks"
+license = [
+    "CC-BY-SA-4.0",
+    "MIT-0",
+]
+homepage = "https://github.com/ChennoShen239/sepia-memo"
+
 [sepia-memo."0.2.0"]
 url = "https://packages.typst.org/preview/sepia-memo-0.2.0.tar.gz"
 hash = "sha256-jjWsKTuqWO5GMHbh5vD2OprQdPlV+LjViY3QD2qygEw="
@@ -41577,6 +43597,16 @@ license = [
 ]
 homepage = "https://github.com/Uhrendoktor/sertyp"
 
+[setsuna."0.1.0"]
+url = "https://packages.typst.org/preview/setsuna-0.1.0.tar.gz"
+hash = "sha256-/BPnl3EqSu/WiMJa14tFRt4PGoNSNdK4cg1nqg2zJFY="
+typstDeps = []
+description = "Freeze a moment of style state"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/typstpkg-setsuna"
+
 [shadowed."0.4.0"]
 url = "https://packages.typst.org/preview/shadowed-0.4.0.tar.gz"
 hash = "sha256-p5BTT5g/lNerd3Kv8ahw4HI2GrLU09zB2T7RLHPB/44="
@@ -41723,6 +43753,18 @@ license = [
 ]
 homepage = "https://github.com/shaneworld/HHU-Thesis-Template"
 
+[sheaffer-notes."0.1.0"]
+url = "https://packages.typst.org/preview/sheaffer-notes-0.1.0.tar.gz"
+hash = "sha256-LUxUMNxSaitkSkLelruajmMRb3aNabKrcUncEUDmpYg="
+typstDeps = [
+    "wrap-it_0_1_1",
+]
+description = "Print-friendly course notes with theorems and proofs"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/xegors/sheaffer"
+
 [sheetstorm."0.5.1"]
 url = "https://packages.typst.org/preview/sheetstorm-0.5.1.tar.gz"
 hash = "sha256-3d1qePFO6T7eyg7AoFzx5epb7qFo8VS5J8+VqX1cXsI="
@@ -42132,6 +44174,18 @@ license = [
     "MIT",
 ]
 
+[shuimu-touying."0.5.0"]
+url = "https://packages.typst.org/preview/shuimu-touying-0.5.0.tar.gz"
+hash = "sha256-tcIi6Et8VkhAQUcqzQOJZzBRJGFbWiEY2eODBZP9an8="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "Beamer-style Touying slides in Tsinghua purple"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JSB-Unscarred/shuimu-touying"
+
 [shuimu-touying."0.4.1"]
 url = "https://packages.typst.org/preview/shuimu-touying-0.4.1.tar.gz"
 hash = "sha256-CT5feWSyZuIk57L8TDK0PsvRE4xgRA2ZV7aIJ8mowh8="
@@ -42731,6 +44785,16 @@ license = [
 ]
 homepage = "https://github.com/stanlrt/typst-simple-cheatsheet"
 
+[simple-cornell-notes."0.1.0"]
+url = "https://packages.typst.org/preview/simple-cornell-notes-0.1.0.tar.gz"
+hash = "sha256-ReUZzB7vvD45EoLKPBE88Hu6T5MBcKGNb9yOcmJqgD0="
+typstDeps = []
+description = "Customizable Cornell Notes for typed or handwriten notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kn0kh/simple-cornell-notes"
+
 [simple-csp."0.1.0"]
 url = "https://packages.typst.org/preview/simple-csp-0.1.0.tar.gz"
 hash = "sha256-kVZAnvbemJv6rVM+0+yTMNVVixgghXXaGmO7EA12lzM="
@@ -42741,6 +44805,16 @@ license = [
 ]
 homepage = "https://github.com/DaraMac/simple-csp"
 
+[simple-cv."0.1.0"]
+url = "https://packages.typst.org/preview/simple-cv-0.1.0.tar.gz"
+hash = "sha256-/dDXR/GaEdG2zPxeW/AnOt8spTEw6ZN0195WVvxkb7g="
+typstDeps = []
+description = "A simple curriculum vitae"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/yuanlx27/simple-cv"
+
 [simple-cvut-report."0.2.0"]
 url = "https://packages.typst.org/preview/simple-cvut-report-0.2.0.tar.gz"
 hash = "sha256-kmtCoNO2j8pEXAk1wNaCwZzyNlh/aQbqZLVaugw5zDo="
@@ -42838,6 +44912,23 @@ license = [
 ]
 homepage = "https://gitlab.inria.fr/soliman/inria-touying-theme"
 
+[simple-ntnu-report."0.1.3"]
+url = "https://packages.typst.org/preview/simple-ntnu-report-0.1.3.tar.gz"
+hash = "sha256-26IdXDsomRzNAnlFvIoVnnAjbcXvL/u67QXlfBXYz08="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "icu-datetime_0_2_2",
+    "swank-tex_0_1_0",
+    "zero_0_7_1",
+]
+description = "Shorter academic reports at NTNU in Trondheim"
+license = [
+    "AGPL-3.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/torsteinnh/simple-ntnu-report"
+
 [simple-ntnu-report."0.1.2"]
 url = "https://packages.typst.org/preview/simple-ntnu-report-0.1.2.tar.gz"
 hash = "sha256-iUu2XA/Yr9ioElNlOHxoTKr+VjvVWlYrDq5wBOOmvag="
@@ -43154,6 +45245,19 @@ license = [
 ]
 homepage = "https://github.com/soliprem/unibo-thesis-template"
 
+[simple-unimi-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/simple-unimi-thesis-0.2.0.tar.gz"
+hash = "sha256-K3HNP6tGzupdHFhlwAOO0nxtbQpUHe/urfGojgSSonU="
+typstDeps = [
+    "touying_0_8_0",
+    "zebraw_0_6_3",
+]
+description = "Unofficial thesis and presentation template for the University of Milan"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/VictuarVi/Template-Tesi-UniMi"
+
 [simple-unimi-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/simple-unimi-thesis-0.1.1.tar.gz"
 hash = "sha256-h0CcR+clENTBbDKKv0EsWQ8AAEnWpp+mBurEv2IxRgU="
@@ -43388,6 +45492,22 @@ license = [
 ]
 homepage = "https://github.com/Lukinhasram/slr8"
 
+[slydekit."0.5.1"]
+url = "https://packages.typst.org/preview/slydekit-0.5.1.tar.gz"
+hash = "sha256-j7DcpjQrAMsqfoNpLxT47WC6IminpG5/2By+ujc64uY="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "lilaq_0_6_0",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+]
+description = "A package to easily create presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/slydekit"
+
 [slydekit."0.5.0"]
 url = "https://packages.typst.org/preview/slydekit-0.5.0.tar.gz"
 hash = "sha256-VIfNaLwvXlA/i6jiYWmcDyvg+jREXmfAPUpu8nWKyD8="
@@ -43772,6 +45892,18 @@ license = [
 ]
 homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
 
+[solveng."0.1.0"]
+url = "https://packages.typst.org/preview/solveng-0.1.0.tar.gz"
+hash = "sha256-FcUE6J4+Eanf1bhhVSQgpzMc3Y8hXT3IPAoJ2A91GGc="
+typstDeps = [
+    "simple-plot_1_1_0",
+]
+description = "Calculate the math you write, with units and every step shown"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BierDav/solveng"
+
 [solving-physics."0.1.0"]
 url = "https://packages.typst.org/preview/solving-physics-0.1.0.tar.gz"
 hash = "sha256-aioIHCKBnf8BBlYvO1UtrQ27o1/oCEvRieY1I29V3Sg="
@@ -43998,6 +46130,20 @@ license = [
 ]
 homepage = "https://github.com/YouXam/soviet-matrix"
 
+[specsnip."0.1.0"]
+url = "https://packages.typst.org/preview/specsnip-0.1.0.tar.gz"
+hash = "sha256-sL3OTCjJWkNJXzEGYKtia/SbfJLC61NdRqD/YBXtyZ0="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "tidy_0_4_3",
+]
+description = "A package to query C code and headers using Tree-Sitter"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/nineff/specsnip"
+
 [spicky."0.1.0"]
 url = "https://packages.typst.org/preview/spicky-0.1.0.tar.gz"
 hash = "sha256-BnQ2WpntyXtlDrFAySi9P0XgqVUbesAovrOVM8m1S94="
@@ -44078,6 +46224,18 @@ license = [
 ]
 homepage = "https://github.com/lublak/typst-spreet-package"
 
+[sprig."0.8.0"]
+url = "https://packages.typst.org/preview/sprig-0.8.0.tar.gz"
+hash = "sha256-34Lf4Pe0JSPgbW3ewfm0MlFH+seU3CfyZC8Yyhcqd6Q="
+typstDeps = [
+    "nibart_0_3_0",
+]
+description = "Content-sized mind maps in six layouts with custom shapes and text bounds"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/sprig"
+
 [sprig."0.1.0"]
 url = "https://packages.typst.org/preview/sprig-0.1.0.tar.gz"
 hash = "sha256-yZ4+je1yET26cvnGIhFekgOBXyUopgsG+Cb4gjiO0H8="
@@ -44107,6 +46265,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/springer-spaniel"
 
+[sprintf."0.1.1"]
+url = "https://packages.typst.org/preview/sprintf-0.1.1.tar.gz"
+hash = "sha256-uoq5pOC6HJfJiMJ5lVRj5J8eR9XG0cxWnxWLI2xK064="
+typstDeps = []
+description = "`%`-style (printf) str format"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nimtypst/sprintf"
+
 [sprintf."0.1.0"]
 url = "https://packages.typst.org/preview/sprintf-0.1.0.tar.gz"
 hash = "sha256-9heRg++Qq76cp3LR02bL05M8XFU03hyGDw47mLa6k/4="
@@ -44277,6 +46445,16 @@ license = [
 ]
 homepage = "https://github.com/Akilon27/stacked"
 
+[stagehand."0.2.0"]
+url = "https://packages.typst.org/preview/stagehand-0.2.0.tar.gz"
+hash = "sha256-vN70j+HW3mL/n25axUAf+xpmtfrRyQYfjIxY5Wf2awg="
+typstDeps = []
+description = "Easily create beautiful stageplays"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aarquelle/stagehand"
+
 [stagehand."0.1.0"]
 url = "https://packages.typst.org/preview/stagehand-0.1.0.tar.gz"
 hash = "sha256-gKT0JP+yAYFaBmt8b5wfAjQ0gyQB0NbCmXAcz3Yn+UQ="
@@ -44287,6 +46465,16 @@ license = [
 ]
 homepage = "https://github.com/aarquelle/stagehand"
 
+[stair-division."0.1.1"]
+url = "https://packages.typst.org/preview/stair-division-0.1.1.tar.gz"
+hash = "sha256-O0h5cbmU6X4VPmyDeYw/mNfUYANzSKfNGMXKx+AADUc="
+typstDeps = []
+description = "Synthetic division (Ruffini's rule) tableaux: the three-row division box and the stacked factorization staircase. Computes the arithmetic and draws it, no dependencies"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/stair-division"
+
 [stair-division."0.1.0"]
 url = "https://packages.typst.org/preview/stair-division-0.1.0.tar.gz"
 hash = "sha256-NLRbRLajPf0M2kBFRRdmSH0GyQHpPtBqLwalBQUErVs="
@@ -44297,6 +46485,48 @@ license = [
 ]
 homepage = "https://github.com/13Stokes31/ruffini"
 
+[starchy-junia."0.3.1"]
+url = "https://packages.typst.org/preview/starchy-junia-0.3.1.tar.gz"
+hash = "sha256-spJ0QAyt/X0Dm98nQ1j2abLI3THKHiVqY/aM19Qo43E="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "echarm_0_4_0",
+    "fletcher_0_5_8",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+    "timeliney_0_4_0",
+    "zap_0_6_0",
+]
+description = "Reports following JUNIA's writing charter"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/MathYeiv/starchy-junia"
+
+[starchy-junia."0.3.0"]
+url = "https://packages.typst.org/preview/starchy-junia-0.3.0.tar.gz"
+hash = "sha256-FnQv6OAkOeV06NYuBpENJa2/5HraO25fxxssgx+ZBrI="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "echarm_0_4_0",
+    "fletcher_0_5_8",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+    "timeliney_0_4_0",
+    "zap_0_6_0",
+]
+description = "Reports following JUNIA's writing charter"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/MathYeiv/starchy-junia"
+
 [starchy-junia."0.2.1"]
 url = "https://packages.typst.org/preview/starchy-junia-0.2.1.tar.gz"
 hash = "sha256-sO5CLuoDnf4UzupiH+zm4ksTcaSfiSFlTMyxnCOKJ6o="
@@ -44366,6 +46596,16 @@ license = [
 ]
 homepage = "https://codeberg.org/MathYeiv/starchy-junia"
 
+[stargazing."0.1.0"]
+url = "https://packages.typst.org/preview/stargazing-0.1.0.tar.gz"
+hash = "sha256-AlDaYDbNriwTIwiMYFoajAnzESeku87cir87i3gF3DI="
+typstDeps = []
+description = "Typeset regression tables from model results"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/Orpheus-21/stargazing"
+
 [starry-ulfg."0.2.0"]
 url = "https://packages.typst.org/preview/starry-ulfg-0.2.0.tar.gz"
 hash = "sha256-8526Y+PnNM2eRYEpkO/0w+TfxuZOgMUEoa4H4AATH+4="
@@ -45660,6 +47900,16 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/typst-symbolx"
 
+[synapse."0.1.2"]
+url = "https://packages.typst.org/preview/synapse-0.1.2.tar.gz"
+hash = "sha256-+nGVZvCeF2zl3lxJUWB5MbfgA1/5z9EQImCUwtLGW8I="
+typstDeps = []
+description = "Synapse is a package offering an easy way to have every reference of a concept linked to its introduction throughout a document. This is heavily inspired by the knowledge package for LaTeX, but with a more idiomatic API"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Robotechnic/synapse"
+
 [synapse."0.1.1"]
 url = "https://packages.typst.org/preview/synapse-0.1.1.tar.gz"
 hash = "sha256-rsCdkTTLjjg6mOQx2NHDnszYr3zI2c+AG05vxyD/Rgk="
@@ -45680,6 +47930,18 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/synapse"
 
+[synkit."0.1.1"]
+url = "https://packages.typst.org/preview/synkit-0.1.1.tar.gz"
+hash = "sha256-5JcSuMhyZ8vsgTB8Rp1kFbOxkY8mWslsEJXQX0IpzBw="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A toolkit to create syntactic representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
 [synkit."0.1.0"]
 url = "https://packages.typst.org/preview/synkit-0.1.0.tar.gz"
 hash = "sha256-8wOslIT+Y9KEQ7TbMYwdbIQ+HFkqcaiVt7e/F+xmSdQ="
@@ -47243,6 +49505,16 @@ license = [
 ]
 homepage = "https://github.com/TGM-HIT/typst-diploma-thesis"
 
+[thaibreak."0.2.0"]
+url = "https://packages.typst.org/preview/thaibreak-0.2.0.tar.gz"
+hash = "sha256-hSo5eyYLqAivZ76OlpBEiXPwnoT/Nl4GfmOFnQyEgUY="
+typstDeps = []
+description = "Natural Thai word segmentation and line breaking using dictionary trie"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/kamthorn/thai-break"
+
 [thaibreak."0.1.0"]
 url = "https://packages.typst.org/preview/thaibreak-0.1.0.tar.gz"
 hash = "sha256-w5tBr2xY3AjjEtXNsY3Raz48fppbIXcsf7G7gKW5BDA="
@@ -47273,6 +49545,16 @@ license = [
 ]
 homepage = "https://github.com/Danila-Bain/typst-theorems"
 
+[theoframe."0.4.2"]
+url = "https://packages.typst.org/preview/theoframe-0.4.2.tar.gz"
+hash = "sha256-l+yjDlcEJwpNHBSCzyvqGotPd+4vckSojdnbviK7dIQ="
+typstDeps = []
+description = "A theorem environment package developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/theoframe"
+
 [theoframe."0.4.1"]
 url = "https://packages.typst.org/preview/theoframe-0.4.1.tar.gz"
 hash = "sha256-1S05Ynkmrosb9zTtLlTvczMfTmtcjGa/l8RLjFJqP1M="
@@ -47524,6 +49806,16 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/typst-theorion"
 
+[thesis-simple-uofg."0.1.0"]
+url = "https://packages.typst.org/preview/thesis-simple-uofg-0.1.0.tar.gz"
+hash = "sha256-BQaIyHKGCbo5lguRMimPfrCLsqex34xYkghxDXiRMys="
+typstDeps = []
+description = "Simple PhD thesis template for the University of Glasgow"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/surobaki/thesis-simple-uofg-typst"
+
 [thesist."1.1.0"]
 url = "https://packages.typst.org/preview/thesist-1.1.0.tar.gz"
 hash = "sha256-axYyGm3H3KRVU+Htyvq8OBmWzbiazkPN/32MThP33Ts="
@@ -47816,6 +50108,18 @@ license = [
     "MIT",
 ]
 
+[tidymind."0.3.0"]
+url = "https://packages.typst.org/preview/tidymind-0.3.0.tar.gz"
+hash = "sha256-uM/AWIsP9LhRJOFj8ybggH80luUHFjltCDx39XeY2WI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw tidy horizontal mind maps with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pierryangelo/tidymind"
+
 [tidymind."0.2.0"]
 url = "https://packages.typst.org/preview/tidymind-0.2.0.tar.gz"
 hash = "sha256-3gHSPRSc96hGMI/PSVHfws1Ph+EJGyczW5jTWlupXkk="
@@ -48069,6 +50373,16 @@ license = [
 ]
 homepage = "https://github.com/bastienvoirin/tierpist"
 
+[timble."1.4.0"]
+url = "https://packages.typst.org/preview/timble-1.4.0.tar.gz"
+hash = "sha256-FI8HbVP1rK+5v+Dc6pzOb853gBLnU5RjMnBlBANxxQ8="
+typstDeps = []
+description = "Draw and style precise time tables with ease"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/timble"
+
 [timble."1.3.0"]
 url = "https://packages.typst.org/preview/timble-1.3.0.tar.gz"
 hash = "sha256-TFouSrj/zdmpIO/MVStBks9qQRPirmkrO/AigAqsn6s="
@@ -49100,6 +51414,18 @@ license = [
 ]
 homepage = "https://github.com/touying-typ/touying"
 
+[touying-ambrosia."0.1.0"]
+url = "https://packages.typst.org/preview/touying-ambrosia-0.1.0.tar.gz"
+hash = "sha256-vO4w7Y4X6LeGNNEOh6nOf9wCwANwAu7iWCosWh9tpsA="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "Touying slides with configurable layouts and color palettes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/inspiros/touying-ambrosia"
+
 [touying-aqua."0.8.0"]
 url = "https://packages.typst.org/preview/touying-aqua-0.8.0.tar.gz"
 hash = "sha256-vz5dVhedccoD0Ge4rkZpm9bQ3wdcAAdPDCiLsQYZJqk="
@@ -49532,6 +51858,18 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_FLOW"
 
+[touying-greyc-ambrosia."0.2.0"]
+url = "https://packages.typst.org/preview/touying-greyc-ambrosia-0.2.0.tar.gz"
+hash = "sha256-ya1Z/BKRrETKZX3gxqZpbdZa0r9EUEoYMIuJX/aIlds="
+typstDeps = [
+    "touying-ambrosia_0_1_0",
+]
+description = "Unofficial GREYC slides with configurable Touying layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/inspiros/touying-greyc-ambrosia"
+
 [touying-greyc-ambrosia."0.1.0"]
 url = "https://packages.typst.org/preview/touying-greyc-ambrosia-0.1.0.tar.gz"
 hash = "sha256-5EFYOMxzJJdwiUatoK+/PNJ8HIeKnQ3QXZfazItExK4="
@@ -49618,6 +51956,19 @@ license = [
 ]
 homepage = "https://codeberg.org/songwupei/touying-matcha"
 
+[touying-nasapunk."0.1.0"]
+url = "https://packages.typst.org/preview/touying-nasapunk-0.1.0.tar.gz"
+hash = "sha256-CR+/s9rrhqeXKdjFFioSaq1qHzcmi1lslKQ0U/TtDco="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "An aerospace mission-briefing slide theme for Touying"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/KKKZOZ/touying-nasapunk"
+
 [touying-ppt-hustvn."0.1.0"]
 url = "https://packages.typst.org/preview/touying-ppt-hustvn-0.1.0.tar.gz"
 hash = "sha256-GoTSBixslKUMrn24VT3g/galjwOPKzBAkrJ1ImhyF+A="
@@ -49703,6 +52054,18 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_USTC_CS"
 
+[touying-quarto-clean."0.2.1"]
+url = "https://packages.typst.org/preview/touying-quarto-clean-0.2.1.tar.gz"
+hash = "sha256-bCReQFwhIIWUTdBoeUnFTOxAkkEQ14XI1Q87LEM2/Yo="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A Clean Slide Theme for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
+
 [touying-quarto-clean."0.2.0"]
 url = "https://packages.typst.org/preview/touying-quarto-clean-0.2.0.tar.gz"
 hash = "sha256-c2sv8cVsQgog9NaPJoTBwdySt70VVsVzPcIhe1p1LQE="
@@ -50156,6 +52519,21 @@ license = [
 ]
 homepage = "https://github.com/thy0s/touying-simpres"
 
+[touying-ufac-unofficial."0.2.0"]
+url = "https://packages.typst.org/preview/touying-ufac-unofficial-0.2.0.tar.gz"
+hash = "sha256-VboomdkxWMbAKhcMuWxFKGgAOs6MHg/qryMkZ8zcDEM="
+typstDeps = [
+    "codly_1_3_0",
+    "linguify_0_5_0",
+    "touying_0_7_4",
+]
+description = "Lecture slides for the Federal University of Acre (UFAC"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/lucaslrodri/touying-ufac-unofficial"
+
 [touying-ufac-unofficial."0.1.0"]
 url = "https://packages.typst.org/preview/touying-ufac-unofficial-0.1.0.tar.gz"
 hash = "sha256-xj2Cf2ZuUECWb5PXh9+0zYX3geHjt56xcm/vSLFQp7o="
@@ -51314,6 +53692,26 @@ license = [
 ]
 homepage = "https://github.com/rice8y/typarium"
 
+[typart."0.2.1"]
+url = "https://packages.typst.org/preview/typart-0.2.1.tar.gz"
+hash = "sha256-cKLa6/PnW8tAGOkjLyd/WTb7x1MZLib2ILeYxcOgngA="
+typstDeps = []
+description = "Fast SmartArt-style diagrams and flowcharts"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/CRAG666/typart"
+
+[typart."0.2.0"]
+url = "https://packages.typst.org/preview/typart-0.2.0.tar.gz"
+hash = "sha256-4m+tQAjeaKivzrzr9kDMKTV9i1TLBhGaFuvc1gOa4I4="
+typstDeps = []
+description = "Fast SmartArt-style diagrams and flowcharts"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/CRAG666/typart"
+
 [typart."0.1.1"]
 url = "https://packages.typst.org/preview/typart-0.1.1.tar.gz"
 hash = "sha256-4D4XiDhTjPgvWvjoDYrdfMZxvVG5xhJMspvOOUrnxaw="
@@ -51388,6 +53786,18 @@ license = [
 ]
 homepage = "https://github.com/freundTech/typst-typearea"
 
+[typed-dsa."0.7.0"]
+url = "https://packages.typst.org/preview/typed-dsa-0.7.0.tar.gz"
+hash = "sha256-uMrQ+RQcYF+isjhpbdtv63iDFceEzZQ4xtp1VLAuVx4="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure and algorithm diagrams with operation transitions and teaching traces"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
 [typed-dsa."0.6.0"]
 url = "https://packages.typst.org/preview/typed-dsa-0.6.0.tar.gz"
 hash = "sha256-J0psZztIH/dFt8O02EFixHCWCmjsPA47Ct5DndVxSFE="
@@ -51484,6 +53894,30 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-dsa"
 
+[typed-physics."0.3.0"]
+url = "https://packages.typst.org/preview/typed-physics-0.3.0.tar.gz"
+hash = "sha256-6C7EWgb435SqFHXgLdjf4FIogyL6Egu57woSkdLdvuI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declare mechanics and DC circuit systems and derive consistent physics diagrams and mechanics solutions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-physics"
+
+[typed-physics."0.2.0"]
+url = "https://packages.typst.org/preview/typed-physics-0.2.0.tar.gz"
+hash = "sha256-z48Nhxazh1FphfKsT1JmJ/RXiEiN/z/rgn4Lrdml4uw="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declare mechanics and DC circuit systems and derive consistent physics diagrams and mechanics solutions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-physics"
+
 [typed-physics."0.1.1"]
 url = "https://packages.typst.org/preview/typed-physics-0.1.1.tar.gz"
 hash = "sha256-UmOKpRLrRd5KnaflE2c0YNJNpFCTP6LF4naKAJ54AtE="
@@ -51508,6 +53942,32 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-physics"
 
+[typed-scores."0.6.1"]
+url = "https://packages.typst.org/preview/typed-scores-0.6.1.tar.gz"
+hash = "sha256-MvCF4TQUh9y6Oioo7IFa7Uedu0LpurBjiVDsESVABio="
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
+[typed-scores."0.6.0"]
+url = "https://packages.typst.org/preview/typed-scores-0.6.0.tar.gz"
+hash = "sha256-uEnROx4n9c7uqV80II1/uSScBPGAuE4K6BrjXfsy+4k="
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
 [typed-scores."0.5.1"]
 url = "https://packages.typst.org/preview/typed-scores-0.5.1.tar.gz"
 hash = "sha256-DlRbwI90foP5Uw2jLpCboeV4o/fxReO+MiMrQvhHfX4="
@@ -51586,6 +54046,32 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-scores"
 
+[typed-smiles."0.13.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.13.0.tar.gz"
+hash = "sha256-E/HEKmv6i40jCf8Csz8pCi0sZCXdRiZ3OXxrPNBobSc="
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
+[typed-smiles."0.12.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.12.0.tar.gz"
+hash = "sha256-r55X4Ufa0UNY+/evbOXko/30e4f4ZDVzs+aHtgi+wkU="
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
 [typed-smiles."0.11.0"]
 url = "https://packages.typst.org/preview/typed-smiles-0.11.0.tar.gz"
 hash = "sha256-XfDl/AwLhyw0iWG5MntzPpUql/Kir0HGXqOI/BXZlos="
@@ -51874,6 +54360,26 @@ license = [
 ]
 homepage = "https://github.com/rice8y/typixel"
 
+[typo-stp."0.1.1"]
+url = "https://packages.typst.org/preview/typo-stp-0.1.1.tar.gz"
+hash = "sha256-ahwb+dmG6/sHSpTCVHGAats8TjySOuRBnLVtmLjBxHY="
+typstDeps = []
+description = "Unofficial template for BSUIR documents enterprise standard"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Yakush-A/typstp"
+
+[typo-stp."0.1.0"]
+url = "https://packages.typst.org/preview/typo-stp-0.1.0.tar.gz"
+hash = "sha256-9+y/borgJxbQAe6qKec38J2NV1i//zj65BC5Zv8ovCg="
+typstDeps = []
+description = "Unofficial template for BSUIR documents enterprise standard [https://www.bsuir.by/m/12_100229_1_185586.pdf"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Yakush-A/typstp"
+
 [typograph."0.3.0"]
 url = "https://packages.typst.org/preview/typograph-0.3.0.tar.gz"
 hash = "sha256-iXbojzeqb77a2fWBXIIXK5vZk8aGKwk1Z7Z1NLvo8Js="
@@ -52537,6 +55043,17 @@ license = [
 ]
 homepage = "https://github.com/patrick-kidger/typsy"
 
+[typtorial."0.1.0"]
+url = "https://packages.typst.org/preview/typtorial-0.1.0.tar.gz"
+hash = "sha256-QEwaGjUUjvkEn79vVJKuh6/at5yr4bF+2k0st41+Ca0="
+typstDeps = []
+description = "Step-by-step code tutorials with automatic diff highlighting"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/ionas-dev/typtorial"
+
 [typwire."0.1.0"]
 url = "https://packages.typst.org/preview/typwire-0.1.0.tar.gz"
 hash = "sha256-Vcr+z7f6qMCL+IrbtSSRtNVtii/BaMkF93Eo9YskUGg="
@@ -52718,6 +55235,16 @@ license = [
 ]
 homepage = "https://github.com/ShapeLayer/ucpc-solutions__typst"
 
+[ucph-lehmann-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/ucph-lehmann-thesis-0.1.0.tar.gz"
+hash = "sha256-7wf5gxEHmD6/Mr3yjDxfXXbVZfo597lxzk6Bw95LhDw="
+typstDeps = []
+description = "Thesis template for the University of Copenhagen"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jorgenhost/ucph-lehmann-thesis"
+
 [ucph-nielsine-touying."0.1.3"]
 url = "https://packages.typst.org/preview/ucph-nielsine-touying-0.1.3.tar.gz"
 hash = "sha256-rq9j2T/CZ8dG0kKw+gbZbzffeHY2msVScC94JD8hpiE="
@@ -52859,6 +55386,32 @@ license = [
 ]
 homepage = "https://github.com/davystrong/umbra"
 
+[underhell."1.1.1"]
+url = "https://packages.typst.org/preview/underhell-1.1.1.tar.gz"
+hash = "sha256-hcZ1U2DuovvHZyePs7VSApHzh8KqhpyJp4LTC9pSHuk="
+typstDeps = [
+    "cmarker_0_1_10",
+    "mitex_0_2_7",
+]
+description = "用于创建架空世界内容的文档模板,包括冒险、属性方块、法术卡、世界设定文档。A template for building worldbuilding content: adventures, stat blocks, spell cards, and setting documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kych-net/UHTemp"
+
+[underhell."1.0.0"]
+url = "https://packages.typst.org/preview/underhell-1.0.0.tar.gz"
+hash = "sha256-3DpSL1SoWoIC3B0BN4PL3t4SIxXGQcFLxp4n3Ur8jtc="
+typstDeps = [
+    "cmarker_0_1_10",
+    "mitex_0_2_7",
+]
+description = "用于创建架空世界内容的文档模板,包括冒险、属性方块、法术卡、世界设定文档。A template for building worldbuilding content: adventures, stat blocks, spell cards, and setting documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kych-net/UHTemp"
+
 [underhell."0.3.1"]
 url = "https://packages.typst.org/preview/underhell-0.3.1.tar.gz"
 hash = "sha256-QtGIYoigNiTNEyk17Iz1eI1JwKKSlp5XNb9KL0AF3aQ="
@@ -54669,6 +57222,19 @@ license = [
 ]
 homepage = "https://github.com/uwni/uwnibook-color"
 
+[v-exam."0.1.0"]
+url = "https://packages.typst.org/preview/v-exam-0.1.0.tar.gz"
+hash = "sha256-FJ2nzfoHmZ3joyVOhLbXAfIKvdLCFQ2/9WpQ8U6LVHI="
+typstDeps = [
+    "cetz_0_5_2",
+    "rustycure_0_2_0",
+]
+description = "A toolkit for composing exercises and shuffling multiple-choice or essay exams following Vietnamese MOET standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KieuQuangVu-NCP/v-exam"
+
 [valkyrie."0.2.2"]
 url = "https://packages.typst.org/preview/valkyrie-0.2.2.tar.gz"
 hash = "sha256-9FTVR2mbrCMIrsraUrx8m8U1OwMKzIlvK9ule3cQHLk="
@@ -55195,6 +57761,19 @@ license = [
 ]
 homepage = "https://github.com/sasetz/fiit_template"
 
+[visillos-excelencia."0.3.0"]
+url = "https://packages.typst.org/preview/visillos-excelencia-0.3.0.tar.gz"
+hash = "sha256-95evlQLlenvKyhYMpHpIWECPa/1DNnBh0JHmg5yGHks="
+typstDeps = [
+    "lilaq_0_6_0",
+    "wordometer_0_1_6",
+]
+description = "Unofficial template for Excellence Baccalaureate projects at IES Carmen Martín Gaite (Spain) // Plantilla para los proyectos del Bachillerato de Excelencia del IES Carmen Martín Gaite"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/visillos-excelencia"
+
 [visillos-excelencia."0.2.0"]
 url = "https://packages.typst.org/preview/visillos-excelencia-0.2.0.tar.gz"
 hash = "sha256-LsdhT6OfAb7veWp6AB6HoZQhG3BDJ7PU+qmjNZ8cmNk="
@@ -55719,6 +58298,16 @@ license = [
 ]
 homepage = "https://github.com/MicDZ/typst-wordc"
 
+[wordometer."0.1.6"]
+url = "https://packages.typst.org/preview/wordometer-0.1.6.tar.gz"
+hash = "sha256-+lh7dA6fUZyeTVZuU8sZZDOlWbzo7+Q+4NIX8z37Uts="
+typstDeps = []
+description = "Word counts and document statistics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jollywatt/typst-wordometer"
+
 [wordometer."0.1.5"]
 url = "https://packages.typst.org/preview/wordometer-0.1.5.tar.gz"
 hash = "sha256-8641l2B26RMq4aNzNnFHjJeTzqH0JD/utjOHnn81RS8="
@@ -55945,6 +58534,17 @@ license = [
 ]
 homepage = "https://codeberg.org/loutr/typst-xarrow/"
 
+[xemelgo-etse."0.1.0"]
+url = "https://packages.typst.org/preview/xemelgo-etse-0.1.0.tar.gz"
+hash = "sha256-F6CXEb95OYQSek9KuWlrnBhQflivbkkZkK2i/jpNapc="
+typstDeps = []
+description = "Unofficial TFG report for Computer Engineering at ETSE-USC"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/hugoocoto/xemelgo-etse"
+
 [xmdjy-simple-report-template."0.1.0"]
 url = "https://packages.typst.org/preview/xmdjy-simple-report-template-0.1.0.tar.gz"
 hash = "sha256-WZPAzUI04rYC8NcHffM6dnBOxYmPHq/K8QYovm7YNQM="
@@ -55987,6 +58587,19 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/xodec"
 
+[xwysyy."0.5.0"]
+url = "https://packages.typst.org/preview/xwysyy-0.5.0.tar.gz"
+hash = "sha256-hS1m6GukHCoolqVdKvlSLO2OdFd2fups25klOoO9DMI="
+typstDeps = [
+    "physica_0_9_8",
+    "touying_0_8_0",
+]
+description = "Create academic slides with touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xwysyy/xwysyy-typst"
+
 [xwysyy."0.4.0"]
 url = "https://packages.typst.org/preview/xwysyy-0.4.0.tar.gz"
 hash = "sha256-qsVr3/A2CbB6yq+AdrMPjR0+zljZuyL/iwB4IcQN1V4="
@@ -56106,6 +58719,18 @@ license = [
 ]
 homepage = "https://github.com/barafael/yaaacv-typst"
 
+[yaes."0.1.0"]
+url = "https://packages.typst.org/preview/yaes-0.1.0.tar.gz"
+hash = "sha256-oQXyR4dzSalQZg9R08rcGeNSNGZmGaEzEQcK0tn8GMw="
+typstDeps = [
+    "i-figured_0_2_4",
+]
+description = "Exercise sheets for university teaching"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daalsat42/yaes"
+
 [yagenda."0.1.0"]
 url = "https://packages.typst.org/preview/yagenda-0.1.0.tar.gz"
 hash = "sha256-DqfJMlm2fX+mObaf5e+MSPj6xj70yhNLK3X3S/T7inI="
@@ -56167,6 +58792,16 @@ license = [
 ]
 homepage = "https://github.com/0warning0error/typst-yats"
 
+[yemianfengge."0.1.1"]
+url = "https://packages.typst.org/preview/yemianfengge-0.1.1.tar.gz"
+hash = "sha256-pNBPp+V/t+ajwsTgpDNogetPBFyNNP2CumkfMOa+FAI="
+typstDeps = []
+description = "Page style management"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/typstpkg-pagestyle"
+
 [yemianfengge."0.1.0"]
 url = "https://packages.typst.org/preview/yemianfengge-0.1.0.tar.gz"
 hash = "sha256-UwzwwaW0aoWdAX9NeiaieeBs1nfPn8dZoXMYAOeMwAY="
@@ -56583,6 +59218,16 @@ license = [
 ]
 homepage = "https://github.com/langonne/zen-utbm-report"
 
+[zen-zine."0.5.2"]
+url = "https://packages.typst.org/preview/zen-zine-0.5.2.tar.gz"
+hash = "sha256-CC7HKBcJATBfQBmiNi9PcQZ5O7YxvkBowNRYxPiKv6k="
+typstDeps = []
+description = "Excellently type-set a fun little zine"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/tomeichlersmith/zen-zine"
+
 [zen-zine."0.5.1"]
 url = "https://packages.typst.org/preview/zen-zine-0.5.1.tar.gz"
 hash = "sha256-RM2D7vrfdT1y2LkuZFKBnVvyZcDKSnE4hzetCQnARdM="
@@ -56796,6 +59441,43 @@ license = [
 ]
 homepage = "https://github.com/Ants-Aare/zero-calc"
 
+[zettyp."0.1.0"]
+url = "https://packages.typst.org/preview/zettyp-0.1.0.tar.gz"
+hash = "sha256-Ii2PtDfUaoVfCc0jj7whPps5daSmfL8EHcznuHp7ugc="
+typstDeps = [
+    "valkyrie_0_2_2",
+]
+description = "A Typst-native Zettelkasten note system"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/project-zettypst/zettypst"
+
+[zettyp-core."0.1.0"]
+url = "https://packages.typst.org/preview/zettyp-core-0.1.0.tar.gz"
+hash = "sha256-xke3/mH/pUR4z8o4dALNY8W6mQBmxlDp1wQWfmpdPfM="
+typstDeps = [
+    "zettyp-lsp_0_1_0",
+]
+description = "Model knowledge graphs with source-anchored states"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Project-ZetTypst/ZetTypst"
+
+[zettyp-lsp."0.1.0"]
+url = "https://packages.typst.org/preview/zettyp-lsp-0.1.0.tar.gz"
+hash = "sha256-2B0WjpbbF7DtKo+jVKB3svAQzyGZ5zmdD7XXF7ccses="
+typstDeps = [
+    "zettyp-core_0_1_0",
+]
+description = "Declare source-backed LSP results through Typst announcements"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Project-ZetTypst/ZetTypst"
+
 [zh-format."0.1.1"]
 url = "https://packages.typst.org/preview/zh-format-0.1.1.tar.gz"
 hash = "sha256-1rGB3HSof1ag1a/84ALOvyArFZiiJVvcnWdfj/jGW1s="
