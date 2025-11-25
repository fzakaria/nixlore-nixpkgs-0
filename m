From: "Allemand Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2025-11-25
Date: Tue, 25 Nov 2025 22:24:10 +0000
Message-ID: <465075.patch.4783f10caabd@nixpkgs.nixlore.dev>
In-Reply-To: <465075@nixpkgs.nixlore.dev>
References: <465075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465075/commits/4783f10caabd624d334ac79143f0c186535266c8
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regenerated with maintainers/scripts/update-typst-packages.py.
Data source: typst/packages@2e0e35d.

Upstream reference: https://github.com/typst/packages/commit/2e0e35d5899f92cfb432da883513e58ad6afd225
---
 .../typst/typst-packages-from-universe.toml   | 4059 ++++++++++++++++-
 1 file changed, 3979 insertions(+), 80 deletions(-)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 94db47726ccd..b38d79896359 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -8,6 +8,16 @@ license = [
 ]
 homepage = "https://github.com/soarowl/a2c-nums.git"
 
+[abbr."0.3.0"]
+url = "https://packages.typst.org/preview/abbr-0.3.0.tar.gz"
+hash = "sha256-O8LntWQhCu6yWAJu9Gp/rz3Q/e6cOqesmYkICut/G38="
+typstDeps = []
+description = "An Abbreviations package"
+license = [
+    "MIT",
+]
+homepage = "https://git.sr.ht/~slowjo/typst-abbr"
+
 [abbr."0.2.3"]
 url = "https://packages.typst.org/preview/abbr-0.2.3.tar.gz"
 hash = "sha256-H4zgbFvX14uHH5o2WtCGMtOXxejzTUPgeaObwhy6eak="
@@ -58,6 +68,18 @@ license = [
 ]
 homepage = "https://git.sr.ht/~slowjo/typst-abbr"
 
+[abiding-ifacconf."0.2.1"]
+url = "https://packages.typst.org/preview/abiding-ifacconf-0.2.1.tar.gz"
+hash = "sha256-2/ddqX3thtyv3FNzgJMR5BD50rqlx7VfZmTdojVuBHE="
+typstDeps = [
+    "ctheorems_1_1_3",
+]
+description = "An IFAC-style paper template to publish at conferences for International Federation of Automatic Control"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/avonmoll/ifacconf-typst"
+
 [abiding-ifacconf."0.2.0"]
 url = "https://packages.typst.org/preview/abiding-ifacconf-0.2.0.tar.gz"
 hash = "sha256-AxEtfnFBgRjYgn+PIw6uMES+VtXjDmfnH4NaGDdkFy8="
@@ -94,6 +116,16 @@ license = [
 ]
 homepage = "https://github.com/CrossDark/AbyssBook"
 
+[academic-alt."0.1.0"]
+url = "https://packages.typst.org/preview/academic-alt-0.1.0.tar.gz"
+hash = "sha256-dxm2Mjwm3t+W593lg1JOZfACz/nwYx0kr7VhAFfN/o0="
+typstDeps = []
+description = "A flexible template for university assignments, labs, and homework with customizable details"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alessandromason/typst-university-assignment"
+
 [academic-conf-pre."0.1.0"]
 url = "https://packages.typst.org/preview/academic-conf-pre-0.1.0.tar.gz"
 hash = "sha256-12BrUly7fU/7c0ZB+OMY3UaV7ZpYUSWQUywc042ciL8="
@@ -130,6 +162,22 @@ license = [
 ]
 homepage = "https://github.com/roaldarbol/academicv"
 
+[accelerated-jacow."0.14.0"]
+url = "https://packages.typst.org/preview/accelerated-jacow-0.14.0.tar.gz"
+hash = "sha256-Lq9oWMItaB25qqDZiukAOJTCz/kpkci10JE8NN4Deas="
+typstDeps = [
+    "glossy_0_7_0",
+    "lilaq_0_5_0",
+    "physica_0_9_7",
+    "unify_0_7_1",
+]
+description = "Paper template for conference proceedings in accelerator physics"
+license = [
+    "GPL-3.0-only",
+    "MIT-0",
+]
+homepage = "https://github.com/eltos/accelerated-jacow/"
+
 [accelerated-jacow."0.1.4"]
 url = "https://packages.typst.org/preview/accelerated-jacow-0.1.4.tar.gz"
 hash = "sha256-VQ6n3x5GFa/SHglDNlkN09xBoOYYrwTkfVeRSgjmt0I="
@@ -202,6 +250,16 @@ license = [
 ]
 homepage = "https://github.com/eltos/accelerated-jacow/"
 
+[acrostiche."0.7.0"]
+url = "https://packages.typst.org/preview/acrostiche-0.7.0.tar.gz"
+hash = "sha256-YQ6KGNc/v75uMJhG4y2ioV95tuuVG4CgUNtUaTEqPIQ="
+typstDeps = []
+description = "Manage acronyms and their definitions in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Grisely/packages"
+
 [acrostiche."0.6.0"]
 url = "https://packages.typst.org/preview/acrostiche-0.6.0.tar.gz"
 hash = "sha256-/XY6OuGBYvx6+aXwg1EhMM04swOQ7asp3JgLk/JEMwM="
@@ -451,6 +509,16 @@ license = [
 ]
 homepage = "https://github.com/a-mhamdi/ailab-isetbz"
 
+[aio-studi-and-thesis."0.1.3"]
+url = "https://packages.typst.org/preview/aio-studi-and-thesis-0.1.3.tar.gz"
+hash = "sha256-VsyMwnkTI1BnBczhxyRWc93tamvJ9sp4gAP0bOpsRIs="
+typstDeps = []
+description = "All-in-one template for students and theses"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fuchs-fabian/typst-template-aio-studi-and-thesis"
+
 [aio-studi-and-thesis."0.1.2"]
 url = "https://packages.typst.org/preview/aio-studi-and-thesis-0.1.2.tar.gz"
 hash = "sha256-b4ThVYZcKwjw2n2Fl2fGcyPJ0J+y6pkMMs+THxDsHv0="
@@ -728,6 +796,26 @@ license = [
 ]
 homepage = "https://github.com/platformer/typst-algorithms"
 
+[algorithmic."1.0.7"]
+url = "https://packages.typst.org/preview/algorithmic-1.0.7.tar.gz"
+hash = "sha256-9EunGGI8vxZS9vFrnLv642JsFzrRoa2wy8jlMj2TS0E="
+typstDeps = []
+description = "Algorithm pseudocode typesetting for Typst, inspired by algorithmicx in LaTeX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typst-community/typst-algorithmic"
+
+[algorithmic."1.0.6"]
+url = "https://packages.typst.org/preview/algorithmic-1.0.6.tar.gz"
+hash = "sha256-mfKZfgNI0YIz+BpR5hdTTeqlfGGY6cUdHU+bMoFySr8="
+typstDeps = []
+description = "Algorithm pseudocode typesetting for Typst, inspired by algorithmicx in LaTeX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typst-community/typst-algorithmic"
+
 [algorithmic."1.0.5"]
 url = "https://packages.typst.org/preview/algorithmic-1.0.5.tar.gz"
 hash = "sha256-FM7k3Rkmwm0HKWqF3iI+79k+0AB84/t3aOfnW20VPjg="
@@ -788,6 +876,16 @@ license = [
 ]
 homepage = "https://github.com/lf-/typst-algorithmic"
 
+[almost-tud-letter."0.1.0"]
+url = "https://packages.typst.org/preview/almost-tud-letter-0.1.0.tar.gz"
+hash = "sha256-92+hJJRON4bktPx9JhLPbYeYBKZe3RX9QfAv3F0Uy6M="
+typstDeps = []
+description = "A template that (almost!) replicates the TUDelft letter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hugoledoux/almost-tud-letter"
+
 [aloecius-aip."0.0.1"]
 url = "https://packages.typst.org/preview/aloecius-aip-0.0.1.tar.gz"
 hash = "sha256-Z2+ibMjXWOoyNgZyoBRd0KsObc0IVwZezhMz2lHg97M="
@@ -802,6 +900,16 @@ license = [
 ]
 homepage = "https://github.com/Raunak12775/aloecius-aip"
 
+[alterlang."1.0.0"]
+url = "https://packages.typst.org/preview/alterlang-1.0.0.tar.gz"
+hash = "sha256-5FmtkZaDePj9DjPqYdMdmzWdjMVM4CNm6NtuxS5Xrks="
+typstDeps = []
+description = "Translate math operators"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/RodAlc24/typst-alterlang"
+
 [amlos."0.2.1"]
 url = "https://packages.typst.org/preview/amlos-0.2.1.tar.gz"
 hash = "sha256-dKIik7BOkCBjAphoTnO+cz/+HBLaaLu8mPrs/41AoS0="
@@ -1053,6 +1161,26 @@ license = [
 ]
 homepage = "https://github.com/tingerrr/typst-anti-matter"
 
+[aoran."0.1.0"]
+url = "https://packages.typst.org/preview/aoran-0.1.0.tar.gz"
+hash = "sha256-DMcRGpjHcTY4AOSeb3zFQZdVGMq6/b+SX0plaCJH4p0="
+typstDeps = []
+description = "Helper to determine proper articles, like 'a or an"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/swaits-typst-packages/aoran"
+
+[apa7-ish."0.3.0"]
+url = "https://packages.typst.org/preview/apa7-ish-0.3.0.tar.gz"
+hash = "sha256-Ehc+fST2aSi2VT+QCT4K2oyej2scp0wMpM8tXXKUrkM="
+typstDeps = []
+description = "Manuscript template that (mostly) complies with APA7 Style (Work in Progress"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mrwunderbar666/typst-apa7ish"
+
 [apa7-ish."0.2.2"]
 url = "https://packages.typst.org/preview/apa7-ish-0.2.2.tar.gz"
 hash = "sha256-o/iWSpiCWnJwtPhNkkWAoLK+NrHRR//RoHI30PP6RI4="
@@ -1093,6 +1221,18 @@ license = [
 ]
 homepage = "https://github.com/mrwunderbar666/typst-apa7ish"
 
+[ape."0.4.2"]
+url = "https://packages.typst.org/preview/ape-0.4.2.tar.gz"
+hash = "sha256-sYXxxZStirvbGrkGtF7QalmHsU1O1sioudRi2ZlhxDY="
+typstDeps = [
+    "cetz_0_3_2",
+    "cetz-plot_0_1_1",
+]
+description = "Stop monkeying around with your layouts! Get sophisticated with Ape for Typst"
+license = [
+    "MIT",
+]
+
 [ape."0.4.1"]
 url = "https://packages.typst.org/preview/ape-0.4.1.tar.gz"
 hash = "sha256-ngFhXySkHryy+mTGP4dFgNtnPC9NdpBsbZMhoRda0eM="
@@ -1187,6 +1327,18 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[arborly."0.3.2"]
+url = "https://packages.typst.org/preview/arborly-0.3.2.tar.gz"
+hash = "sha256-q50izXGjCGEmik54xQ72wxRTk1WU5DWnG2RD9YLzOBQ="
+typstDeps = [
+    "mantys_1_0_2",
+]
+description = "A library for producing beautiful syntax tree graphs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pearcebasmanm/arborly"
+
 [arborly."0.3.1"]
 url = "https://packages.typst.org/preview/arborly-0.3.1.tar.gz"
 hash = "sha256-c+7milmTqT1pjCkWvXY9vOZ1M7ZhOn25uHESzWo7NqY="
@@ -1247,6 +1399,16 @@ license = [
 ]
 homepage = "https://github.com/pearcebasmanm/arborly"
 
+[arkheion."0.1.1"]
+url = "https://packages.typst.org/preview/arkheion-0.1.1.tar.gz"
+hash = "sha256-lPz7n7UtbC18rG6UJfXrt925IFrZg+KbcMcVEsxIGng="
+typstDeps = []
+description = "A simple template reproducing popular arXiv templates"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mgoulao/arkheion"
+
 [arkheion."0.1.0"]
 url = "https://packages.typst.org/preview/arkheion-0.1.0.tar.gz"
 hash = "sha256-6GxMbR4HDMCWsQDYWZnlcjcb5gpWtyMxReJ9BfGoCbM="
@@ -1323,6 +1485,18 @@ license = [
 ]
 homepage = "https://github.com/waterlens/ascii-matrix"
 
+[aspirationally."0.1.0"]
+url = "https://packages.typst.org/preview/aspirationally-0.1.0.tar.gz"
+hash = "sha256-yjigsQIk7EYckbdlL3rr2yL5L65lprkllo9ULrheVcA="
+typstDeps = [
+    "blinky_0_2_0",
+]
+description = "A clean and minimal template for academic cover letters, teaching statements, or research statements"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/breezykermo/aspirationally"
+
 [athena-tu-darmstadt-exercise."0.2.0"]
 url = "https://packages.typst.org/preview/athena-tu-darmstadt-exercise-0.2.0.tar.gz"
 hash = "sha256-dtDAL9DwtJStoXylWkSWIfYJcV24lB5kw9fC9YXwJME="
@@ -1379,6 +1553,38 @@ license = [
 ]
 homepage = "https://github.com/aargar1/atomic"
 
+[ats-friendly-resume."0.1.1"]
+url = "https://packages.typst.org/preview/ats-friendly-resume-0.1.1.tar.gz"
+hash = "sha256-8lsTVodasic/r6cZGcXdkk5uVpX8/oRQqDT3vVkFHgM="
+typstDeps = []
+description = "A simple ats friendly resume built for developers"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/aybangueco/ats-friendly-resume"
+
+[ats-friendly-resume."0.1.0"]
+url = "https://packages.typst.org/preview/ats-friendly-resume-0.1.0.tar.gz"
+hash = "sha256-S8fMM5dDx48PfVVPufsPAGiB/oQdsczhl1e3ILin95c="
+typstDeps = []
+description = "A simple ats friendly resume built for developers"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/aybangueco/ats-friendly-resume"
+
+[auto-div."0.1.0"]
+url = "https://packages.typst.org/preview/auto-div-0.1.0.tar.gz"
+hash = "sha256-nQk0gdBfX95TKBS3LFAORTX6/3tL8iBMx+TetMH+HCA="
+typstDeps = [
+    "fractus_0_1_0",
+]
+description = "Automatic polynomial division"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/euwbah/typst-packages/tree/auto-div"
+
 [autofletcher."0.1.1"]
 url = "https://packages.typst.org/preview/autofletcher-0.1.1.tar.gz"
 hash = "sha256-ELyFlfYqV8unjzWmNs9FfDOifSAUYBOgt4R7ZzCQRdg="
@@ -1532,6 +1738,16 @@ license = [
 ]
 homepage = "https://github.com/isaacew/bamdone-ieeeconf"
 
+[bamdone-rebuttal."0.1.2"]
+url = "https://packages.typst.org/preview/bamdone-rebuttal-0.1.2.tar.gz"
+hash = "sha256-q8CzTorSifqbqPDF9xhYyYNG3nNxRIRXRIguuLPopew="
+typstDeps = []
+description = "Rebuttal/response letter template that allows authors to respond to feedback given by reviewers in a peer-review process on a point-by-point basis"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/avonmoll/bamdone-rebuttal"
+
 [bamdone-rebuttal."0.1.1"]
 url = "https://packages.typst.org/preview/bamdone-rebuttal-0.1.1.tar.gz"
 hash = "sha256-0bLWbhrVzFBC95gE6eNeRbMjh3mYHQyXQSBE+5gecIM="
@@ -1552,6 +1768,48 @@ license = [
 ]
 homepage = "https://github.com/avonmoll/bamdone-rebuttal"
 
+[bananote."0.1.0"]
+url = "https://packages.typst.org/preview/bananote-0.1.0.tar.gz"
+hash = "sha256-8ktfRrHFLJVJNCRFhEWkJ4duxJIpmI4/huo+LSu/R8Q="
+typstDeps = [
+    "pergamon_0_5_0",
+]
+description = "Nice template for research notes with splashes of yellow"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/coli-saar/bananote"
+
+[barcala."0.2.0"]
+url = "https://packages.typst.org/preview/barcala-0.2.0.tar.gz"
+hash = "sha256-UCYioY6njOABEM6xNCwxcPa4TL7xQCt3yJnM66sZJY8="
+typstDeps = [
+    "lilaq_0_5_0",
+    "physica_0_9_6",
+    "valkyrie_0_2_2",
+    "zero_0_5_0",
+]
+description = "A report template for UNLP students, specially for engineering"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JuanM04/barcala"
+
+[barcala."0.1.5"]
+url = "https://packages.typst.org/preview/barcala-0.1.5.tar.gz"
+hash = "sha256-1tOfpPRLS7QOnvROecqzEy3Q//E/pB+xjF6I2tgdvsQ="
+typstDeps = [
+    "lilaq_0_5_0",
+    "physica_0_9_6",
+    "valkyrie_0_2_2",
+    "zero_0_5_0",
+]
+description = "A report template for UNLP students, specially for engineering"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JuanM04/barcala"
+
 [barcala."0.1.4"]
 url = "https://packages.typst.org/preview/barcala-0.1.4.tar.gz"
 hash = "sha256-yRzq6t8JJLc9+BJeBuSxLyBBm6Z9jTcHuVMUE6r6pX4="
@@ -1778,6 +2036,18 @@ license = [
 ]
 homepage = "https://github.com/roland-KA/basic-report-typst-template"
 
+[basic-resume."0.2.9"]
+url = "https://packages.typst.org/preview/basic-resume-0.2.9.tar.gz"
+hash = "sha256-iRPfdb+68aSFQNZ5D7YRx3O4zAFoVEo4wmgJTXJZahs="
+typstDeps = [
+    "scienceicons_0_1_0",
+]
+description = "A simple, standard resume, designed to work well with ATS"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/stuxf/basic-typst-resume-template"
+
 [basic-resume."0.2.8"]
 url = "https://packages.typst.org/preview/basic-resume-0.2.8.tar.gz"
 hash = "sha256-L2+gbjKcciwj/2xAGiKhkU6Uj8cXahP1ZrX+um1RgmA="
@@ -1902,6 +2172,16 @@ license = [
 ]
 homepage = "https://github.com/stuxf/basic-typst-resume-template"
 
+[bean-upm."0.1.0"]
+url = "https://packages.typst.org/preview/bean-upm-0.1.0.tar.gz"
+hash = "sha256-WOhY8YuDqZELAz4+WDN6Ojltt7igcGYL9zw6mVdnc10="
+typstDeps = []
+description = "Universidad Politécnica de Madrid thesis/report template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tikitikitikidesuka/typst-upm-report"
+
 [beautiful-abs."0.1.0"]
 url = "https://packages.typst.org/preview/beautiful-abs-0.1.0.tar.gz"
 hash = "sha256-UEOg8aoRaKZRIJxU+UO8dwnDJQ0jR9rmUwNB9M8t8ak="
@@ -1912,6 +2192,16 @@ license = [
 ]
 homepage = "https://github.com/judgeNotFound/beautiful-abs"
 
+[bei-report."0.1.2"]
+url = "https://packages.typst.org/preview/bei-report-0.1.2.tar.gz"
+hash = "sha256-RSiylTKCCUKpDOlZu5qGuyO2ChADopYXNn7dU8FY1o8="
+typstDeps = []
+description = "An unofficial Typst template for ENSIMAG internship report"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/beatussum/typst-bei-report-template"
+
 [bei-report."0.1.1"]
 url = "https://packages.typst.org/preview/bei-report-0.1.1.tar.gz"
 hash = "sha256-b1Sa3TubVcJiA0vYnoJuelN4ZqsJoa4KCoWL+gcMERY="
@@ -1984,6 +2274,20 @@ license = [
     "Unlicense",
 ]
 
+[biz-report."0.1.0"]
+url = "https://packages.typst.org/preview/biz-report-0.1.0.tar.gz"
+hash = "sha256-L3N+8NRrWSBg4LWaVOCA4SxVDS1eTwnqxlT5sg2uyf4="
+typstDeps = [
+    "droplet_0_3_1",
+    "fontawesome_0_6_0",
+    "wrap-it_0_1_1",
+]
+description = "Multi-chapter business report with tables, infobox, author cutout"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/garethwebber/business-report"
+
 [blind-cvpr."0.5.0"]
 url = "https://packages.typst.org/preview/blind-cvpr-0.5.0.tar.gz"
 hash = "sha256-TQT7Zj0n7OJVfI9btjb/IRzS/1kXzETm6QGM0B5ldwI="
@@ -2075,6 +2379,17 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[board-n-pieces."0.7.0"]
+url = "https://packages.typst.org/preview/board-n-pieces-0.7.0.tar.gz"
+hash = "sha256-7ji0N0Kp4MA/DLs26rGfEgNfZZQsQ+YjUmr8EgrQW3g="
+typstDeps = []
+description = "Display chessboards"
+license = [
+    "MIT",
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/MDLC01/board-n-pieces"
+
 [board-n-pieces."0.6.0"]
 url = "https://packages.typst.org/preview/board-n-pieces-0.6.0.tar.gz"
 hash = "sha256-x2qB8ydJQeyLWmbaC+GGc8+OmLqzAXTS/jI7BVTp3AE="
@@ -2200,6 +2515,16 @@ license = [
     "Apache-2.0",
 ]
 
+[bookletic."0.3.2"]
+url = "https://packages.typst.org/preview/bookletic-0.3.2.tar.gz"
+hash = "sha256-Z5fErCreMD0IEJGQ3PtDHbtEtS8vKz081gB+Z1OolNA="
+typstDeps = []
+description = "Create beautiful booklets with ease"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/harrellbm/Bookletic.git"
+
 [bookletic."0.3.0"]
 url = "https://packages.typst.org/preview/bookletic-0.3.0.tar.gz"
 hash = "sha256-U6mNxN+NdcUFcfF+b//TTFaOotLj9xM8KpCsI4snAlw="
@@ -2229,6 +2554,56 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."1.1.0"]
+url = "https://packages.typst.org/preview/bookly-1.1.0.tar.gz"
+hash = "sha256-pDRNwpALRhhoDWN2JtZbXehLLJ0rJulDetUy50k5ZPY="
+typstDeps = [
+    "drafting_0_2_2",
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "Book template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/book_template"
+
+[bookly."1.0.0"]
+url = "https://packages.typst.org/preview/bookly-1.0.0.tar.gz"
+hash = "sha256-tiL29zkIbVdLBB77WRoj2HSWOuwRgQERVVa6QqutHEU="
+typstDeps = [
+    "drafting_0_2_2",
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "Book template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/book_template"
+
+[bookly."0.1.0"]
+url = "https://packages.typst.org/preview/bookly-0.1.0.tar.gz"
+hash = "sha256-ZetbnU+1w8fTchWOHbj6rnLpDD0wZw0QKIZEwLsg1W8="
+typstDeps = [
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "Book template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
 [booktabs."0.0.4"]
 url = "https://packages.typst.org/preview/booktabs-0.0.4.tar.gz"
 hash = "sha256-EEJk86YztAFJixGvuMQ1fSgY7uiULgFZZ9f/kTS68eM="
@@ -2269,6 +2644,16 @@ license = [
 ]
 homepage = "https://github.com/bzindovic/typst-packages"
 
+[boxed-sheet."0.1.1"]
+url = "https://packages.typst.org/preview/boxed-sheet-0.1.1.tar.gz"
+hash = "sha256-hWj8eSxZy+EvDFKUJuWvme9Js0D8ikXOWmw/PhxgcyI="
+typstDeps = []
+description = "A automatical colored and well organised cheatsheet template for writing daily notes with colored bounding box and line titles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LZHMS/boxed-sheet.git"
+
 [boxed-sheet."0.1.0"]
 url = "https://packages.typst.org/preview/boxed-sheet-0.1.0.tar.gz"
 hash = "sha256-Es5jOwqOPhtbE3vZJKEoH2W/WFJyRdOLVS/fJ7pVcMc="
@@ -2299,13 +2684,36 @@ license = [
 ]
 homepage = "https://app.radicle.xyz/nodes/seed.radicle.garden/rad:z3bYXx6FurPtAURke7sUV8ktrtFNt"
 
-[brilliant-cv."2.0.6"]
-url = "https://packages.typst.org/preview/brilliant-cv-2.0.6.tar.gz"
-hash = "sha256-kcu3pxuMNlsNIvBed4Q9PEnCT9/y7NPcQNfHc5ZvaoQ="
-typstDeps = [
-    "fontawesome_0_5_0",
-]
-description = "💼 another CV template for your job application, yet powered by Typst and more"
+[briefs."0.1.0"]
+url = "https://packages.typst.org/preview/briefs-0.1.0.tar.gz"
+hash = "sha256-tPO3dxvDOWccaXLbwGr2rtVKMU5q8c00obGSiiAmG9A="
+typstDeps = []
+description = "A simple Typst template for letters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tndrle/briefs"
+
+[brilliant-cv."2.0.7"]
+url = "https://packages.typst.org/preview/brilliant-cv-2.0.7.tar.gz"
+hash = "sha256-uy3oUMZzKA2tNsZE+fEMqrAM4I3HcFnSUwCZc6oAFJQ="
+typstDeps = [
+    "brilliant-cv_2_0_6",
+    "fontawesome_0_6_0",
+]
+description = "💼 another CV template for your job application, yet powered by Typst and more"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/yunanwg/brilliant-CV"
+
+[brilliant-cv."2.0.6"]
+url = "https://packages.typst.org/preview/brilliant-cv-2.0.6.tar.gz"
+hash = "sha256-kcu3pxuMNlsNIvBed4Q9PEnCT9/y7NPcQNfHc5ZvaoQ="
+typstDeps = [
+    "fontawesome_0_5_0",
+]
+description = "💼 another CV template for your job application, yet powered by Typst and more"
 license = [
     "Apache-2.0",
 ]
@@ -2469,6 +2877,16 @@ license = [
     "MIT",
 ]
 
+[bye-ubc."0.2.3"]
+url = "https://packages.typst.org/preview/bye-ubc-0.2.3.tar.gz"
+hash = "sha256-tFqwzWsS69SWdP9j5rnpB1fCIgzhoBh1FpPPrkNbkm4="
+typstDeps = []
+description = "A template for theses at the University of British Columbia"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DJDuque/bye-ubc"
+
 [bye-ubc."0.2.2"]
 url = "https://packages.typst.org/preview/bye-ubc-0.2.2.tar.gz"
 hash = "sha256-LOCUeu61I++mdCKZWEJQEZpKPCDheD58qd6858jpGA4="
@@ -2574,6 +2992,18 @@ license = [
     "MIT",
 ]
 
+[cades."0.3.1"]
+url = "https://packages.typst.org/preview/cades-0.3.1.tar.gz"
+hash = "sha256-v1N0a8AxvtT+9Oxj+8o8JgvwcTzqFGMlYCThIEK8bkw="
+typstDeps = [
+    "jogs_0_2_4",
+]
+description = "Generate QR codes in typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Midbin/cades"
+
 [cades."0.3.0"]
 url = "https://packages.typst.org/preview/cades-0.3.0.tar.gz"
 hash = "sha256-zoBTB6qqLMwGqmSGb4TalcWpUwyt1ZG/GOHy8V/pmDA="
@@ -2736,6 +3166,19 @@ license = [
 ]
 homepage = "https://github.com/jiang131072/casual-szu-report"
 
+[catppuccin."1.0.1"]
+url = "https://packages.typst.org/preview/catppuccin-1.0.1.tar.gz"
+hash = "sha256-JU3+A+B9c3FexVtdrMUaPIt2S0HM8EEDzI8mTWBEkdE="
+typstDeps = [
+    "tidy_0_4_3",
+    "valkyrie_0_2_2",
+]
+description = "🪶 Soothing pastel theme for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/catppuccin/typst"
+
 [catppuccin."1.0.0"]
 url = "https://packages.typst.org/preview/catppuccin-1.0.0.tar.gz"
 hash = "sha256-/CwHqCb4TTtto9NNn7SqKtC2L/L1ZqqRkczOGTFkxeg="
@@ -2769,6 +3212,16 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-ccicons"
 
+[cellpress-unofficial."0.1.1"]
+url = "https://packages.typst.org/preview/cellpress-unofficial-0.1.1.tar.gz"
+hash = "sha256-tcztgYuJ2aezrNldO2A15GA/uYXh7bcKxon0byhDTUY="
+typstDeps = []
+description = "Unofficial Cell Press template for Typst"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/mewmew/cellpress-unofficial"
+
 [cellpress-unofficial."0.1.0"]
 url = "https://packages.typst.org/preview/cellpress-unofficial-0.1.0.tar.gz"
 hash = "sha256-ZCR1iYidFEGUO868TXkR0BicnvhFsy9KM8EimrU08MM="
@@ -2994,6 +3447,18 @@ license = [
 ]
 homepage = "https://github.com/johannes-wolf/typst-canvas"
 
+[cetz-plot."0.1.3"]
+url = "https://packages.typst.org/preview/cetz-plot-0.1.3.tar.gz"
+hash = "sha256-xBGfCTiSkHyVcP4WFYj2kfIbowA8YEuHFe18oSg9LDY="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Plotting module for CeTZ"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/cetz-package/cetz-plot"
+
 [cetz-plot."0.1.2"]
 url = "https://packages.typst.org/preview/cetz-plot-0.1.2.tar.gz"
 hash = "sha256-k1spRdo3xHv7NZfFzeXqCQz6lUGogFEkE33LwsYZmuU="
@@ -3140,6 +3605,18 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[charged-vde."1.0.0"]
+url = "https://packages.typst.org/preview/charged-vde-1.0.0.tar.gz"
+hash = "sha256-2ybxBUcgdltcmFZSZHNWsbDXjaK0UsYxWfyLaVVWFqg="
+typstDeps = [
+    "linguify_0_4_2",
+]
+description = "An inofficial VDE-style paper template to publish at VDE Conferences"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/CEJMU/vde.typst"
+
 [chatter."0.1.0"]
 url = "https://packages.typst.org/preview/chatter-0.1.0.tar.gz"
 hash = "sha256-WIVKpYwXsjAMF5Lc0pyPsLzo1IScpoJVV0qRr8WZNHA="
@@ -3279,6 +3756,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/typst-chem-par"
 
+[chemformula."0.1.0"]
+url = "https://packages.typst.org/preview/chemformula-0.1.0.tar.gz"
+hash = "sha256-yjcPTBo+z2ZXMW2tXoxyhKH5IyKtZDDm9VHY1+C79G8="
+typstDeps = []
+description = "Extensible chemical formula formatter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/chemformula"
+
 [chemicoms-paper."0.1.0"]
 url = "https://packages.typst.org/preview/chemicoms-paper-0.1.0.tar.gz"
 hash = "sha256-7wdGjTwZm+6Sf4WyHS6Nyht519sgao6mPE8rTuta9vw="
@@ -3353,6 +3840,16 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/typst-cheq"
 
+[chiandiau."0.1.0"]
+url = "https://packages.typst.org/preview/chiandiau-0.1.0.tar.gz"
+hash = "sha256-njVIUUdUcoTPMZZyAJ0p0AheptYfwzuZbnubdB6k5DY="
+typstDeps = []
+description = "Display tone-based jumpy pronunciations"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/OverflowCat/chiandiau"
+
 [chic-hdr."0.5.0"]
 url = "https://packages.typst.org/preview/chic-hdr-0.5.0.tar.gz"
 hash = "sha256-tS5Cnu+1Lmkgzq9jklvui5vLFvlYuQg6pfEre0pf7gE="
@@ -3440,6 +3937,16 @@ license = [
 ]
 homepage = "https://github.com/soxfox42/chordish"
 
+[chordx."0.6.1"]
+url = "https://packages.typst.org/preview/chordx-0.6.1.tar.gz"
+hash = "sha256-qmXQLHMDGw98RjjzJnKPXTJTjjtRB1aR9teNeI4UEdE="
+typstDeps = []
+description = "A package to write song lyrics with chord diagrams in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ljgago/typst-chords"
+
 [chordx."0.6.0"]
 url = "https://packages.typst.org/preview/chordx-0.6.0.tar.gz"
 hash = "sha256-O65TggkpQmS4GkoO/SYMDSfwdF5J/NnMAGcPUoKZm2c="
@@ -3502,6 +4009,19 @@ license = [
 ]
 homepage = "https://github.com/ljgago/typst-chords"
 
+[chribel."1.1.0"]
+url = "https://packages.typst.org/preview/chribel-1.1.0.tar.gz"
+hash = "sha256-w/DXHuHtAZJTRcGuYbHSE9ABXdALsWW3tCbURTjMVVw="
+typstDeps = [
+    "chribel_1_0_0",
+    "tableau-icons_0_334_1",
+]
+description = "A compact summary template with custom callouts"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-chribel-template"
+
 [chribel."1.0.0"]
 url = "https://packages.typst.org/preview/chribel-1.0.0.tar.gz"
 hash = "sha256-bgyOuNPJRo4XNVnIpXdXwcVRvCXcEePIgiIJBo1Qmf8="
@@ -3685,6 +4205,31 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/typst-citegeist"
 
+[cjk-spacer."0.1.0"]
+url = "https://packages.typst.org/preview/cjk-spacer-0.1.0.tar.gz"
+hash = "sha256-0xr5kO5MgM+U/jlBtJL7aJFqvyDIj0CSxBN7tEP6hKY="
+typstDeps = [
+    "cjk-unbreak_0_2_1",
+    "codly_1_3_0",
+]
+description = "Improves spacing between characters when typesetting Japanese (CJK characters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ryuryu-ymj/cjk-spacer"
+
+[cjk-unbreak."0.2.1"]
+url = "https://packages.typst.org/preview/cjk-unbreak-0.2.1.tar.gz"
+hash = "sha256-f20yye3QpWzyGCvruICJcLsKHjYwMAG2ruHWSD6hNLU="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Remove spaces caused by line breaks around CJK"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KZNS/cjk-unbreak"
+
 [cjk-unbreak."0.2.0"]
 url = "https://packages.typst.org/preview/cjk-unbreak-0.2.0.tar.gz"
 hash = "sha256-M6R3NaJ1bFMGPj7Ro8aMbwrVXe0aDr0iP8BYv2woL4Q="
@@ -3820,6 +4365,20 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[classic-tud-math-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/classic-tud-math-thesis-0.1.0.tar.gz"
+hash = "sha256-X4uqbg+mWkXzX/fgO+knjwvTTSqnzcNYC14fU9782T4="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "hydra_0_6_2",
+    "rich-counters_0_2_2",
+]
+description = "Unofficial template for writing a thesis at the Faculty of Mathematics at TUD"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tibirius24/classic-tud-math-thesis"
+
 [classy-german-invoice."0.3.1"]
 url = "https://packages.typst.org/preview/classy-german-invoice-0.3.1.tar.gz"
 hash = "sha256-y7DUXmWHEjlRK3YxECtgaGGVidaA88piuLNDcJg96Mo="
@@ -3861,6 +4420,22 @@ license = [
 ]
 homepage = "https://github.com/erictapen/typst-invoice"
 
+[classy-tudelft-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/classy-tudelft-thesis-0.1.0.tar.gz"
+hash = "sha256-jerypvYjea5uXairbedKf+uCDVNpyvn8zGyPvHmsbRA="
+typstDeps = [
+    "equate_0_3_2",
+    "physica_0_9_6",
+    "unify_0_7_1",
+    "wrap-it_0_1_1",
+    "zero_0_5_0",
+]
+description = "A classy thesis report in TU Delft style"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Vector04/tudelft-thesis-template"
+
 [clatter."0.1.0"]
 url = "https://packages.typst.org/preview/clatter-0.1.0.tar.gz"
 hash = "sha256-us5EekkEvGF6K0VS71EtjcCTGFAi+ilqM+iQJ5Icg1g="
@@ -3891,6 +4466,63 @@ license = [
 ]
 homepage = "https://github.com/matisiekpl/agh-typst"
 
+[clean-cnam-template."1.3.0"]
+url = "https://packages.typst.org/preview/clean-cnam-template-1.3.0.tar.gz"
+hash = "sha256-hhA+yv0R+EjrFO4gd7TYBE4vQlYpx4jZDCZ5b1piHsg="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "headcount_0_1_0",
+    "hydra_0_6_2",
+    "i-figured_0_2_4",
+]
+description = "A modular and organized template for creating professional documents using CNAM branding and styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomPlanche/clean-cnam-template"
+
+[clean-cnam-template."1.2.0"]
+url = "https://packages.typst.org/preview/clean-cnam-template-1.2.0.tar.gz"
+hash = "sha256-/BECU/XWnGR4rdwfcXpuP7NNi7rVei0uRRySVKdAb5w="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "headcount_0_1_0",
+    "i-figured_0_2_4",
+]
+description = "A modular and organized template for creating professional documents using CNAM branding and styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomPlanche/clean-cnam-template"
+
+[clean-cnam-template."1.1.0"]
+url = "https://packages.typst.org/preview/clean-cnam-template-1.1.0.tar.gz"
+hash = "sha256-LkzJa06bcbML07ZymjSG+bJaUIDziPhTMU73SnSFNCY="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "headcount_0_1_0",
+    "i-figured_0_2_4",
+]
+description = "A modular and organized template for creating professional documents using CNAM branding and styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomPlanche/clean-cnam-template"
+
+[clean-cnam-template."1.0.0"]
+url = "https://packages.typst.org/preview/clean-cnam-template-1.0.0.tar.gz"
+hash = "sha256-JFbOcMEAC3WPCpbIJjbehSyhUq0yoixW79Usfx1Fubk="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "headcount_0_1_0",
+    "i-figured_0_2_4",
+]
+description = "A modular and organized TYPST template for creating professional documents using CNAM branding and styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomPlanche/clean-cnam-template"
+
 [clean-dhbw."0.3.1"]
 url = "https://packages.typst.org/preview/clean-dhbw-0.3.1.tar.gz"
 hash = "sha256-aJkpx80Hh56YvrPHSpPW1hYP8UZsbPBwJvq9vlROROM="
@@ -3958,6 +4590,21 @@ license = [
 ]
 homepage = "https://github.com/roland-KA/clean-dhbw-typst-template"
 
+[clean-hda."0.2.0"]
+url = "https://packages.typst.org/preview/clean-hda-0.2.0.tar.gz"
+hash = "sha256-6B+DQmhUw6m8gGH5QEqJKSt1c4vPgaJZeiIkoxEZMfc="
+typstDeps = [
+    "abbr_0_3_0",
+    "codelst_2_0_2",
+    "glossarium_0_5_6",
+    "hydra_0_6_1",
+]
+description = "Computer Science Thesis for Hochschule Darmstadt (h_da"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/stefan-ctrl/clean-hda-typst-template"
+
 [clean-hda."0.1.0"]
 url = "https://packages.typst.org/preview/clean-hda-0.1.0.tar.gz"
 hash = "sha256-P94SIGHfF+KmFSfOsUQFcsgLqUWjplsAQMevPa96SSw="
@@ -4042,6 +4689,20 @@ license = [
 ]
 homepage = "https://github.com/testspieler09/clean-hwr-template"
 
+[clean-math-paper."0.2.5"]
+url = "https://packages.typst.org/preview/clean-math-paper-0.2.5.tar.gz"
+hash = "sha256-PsQGRUPo52lju3ARmY2C9oKWCc4merfRkDEgON3YgPQ="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "i-figured_0_2_4",
+    "rich-counters_0_2_2",
+]
+description = "A simple and good looking template for mathematical papers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JoshuaLampert/clean-math-paper"
+
 [clean-math-paper."0.2.4"]
 url = "https://packages.typst.org/preview/clean-math-paper-0.2.4.tar.gz"
 hash = "sha256-stmqMjEBgbeQTLrBo3Gdi8lP6rOrm3saOV23WYibCu4="
@@ -4328,6 +4989,28 @@ license = [
 ]
 homepage = "https://github.com/AbdullahHendy/clickworthy-resume"
 
+[cloudy."0.1.1"]
+url = "https://packages.typst.org/preview/cloudy-0.1.1.tar.gz"
+hash = "sha256-5Y78gTdnKnxjTD1uy0FnLUXjnv3p6BcL8+9H+Zhv2XI="
+typstDeps = [
+    "testyfy_0_2_0",
+]
+description = "Create clouds of words"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://gitlab.com/hartang/typst/cloudy"
+
+[cmarker."0.1.7"]
+url = "https://packages.typst.org/preview/cmarker-0.1.7.tar.gz"
+hash = "sha256-ws+3x8u6nUOYZlXJzKJbFIHNUM9gdPYgSvOs+NfgclY="
+typstDeps = []
+description = "Transpile CommonMark Markdown to Typst, from within Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SabrinaJewson/cmarker.typ"
+
 [cmarker."0.1.6"]
 url = "https://packages.typst.org/preview/cmarker-0.1.6.tar.gz"
 hash = "sha256-L/lp2Skb/MUxNYmLL1D2MXW/pkQK8Rw6WgkmBIfnc74="
@@ -4400,6 +5083,18 @@ license = [
 ]
 homepage = "https://github.com/SabrinaJewson/cmarker.typ"
 
+[cob-unofficial."0.1.1"]
+url = "https://packages.typst.org/preview/cob-unofficial-0.1.1.tar.gz"
+hash = "sha256-nsh2cpLyoXF9cHbTmSi9kPp2eQTG6i8HAOtEduXqToA="
+typstDeps = [
+    "hallon_0_1_2",
+]
+description = "Unofficial CoB (The Company of Biologists) template for Typst"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/mewmew/cob-unofficial"
+
 [cob-unofficial."0.1.0"]
 url = "https://packages.typst.org/preview/cob-unofficial-0.1.0.tar.gz"
 hash = "sha256-gIsw3tI15T62pBPUqESOfhr3JyZzZhuTKOcLcxbckKU="
@@ -4412,6 +5107,16 @@ license = [
 ]
 homepage = "https://github.com/mewmew/cob-unofficial"
 
+[codedis."0.2.0"]
+url = "https://packages.typst.org/preview/codedis-0.2.0.tar.gz"
+hash = "sha256-9NUrP9sxPjnH5b+5aL6cZyB25XmL/OonS3K0rlGXW0I="
+typstDeps = []
+description = "A simple package for displaying code"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AugustinWinther/codedis"
+
 [codedis."0.1.0"]
 url = "https://packages.typst.org/preview/codedis-0.1.0.tar.gz"
 hash = "sha256-SWQUciVv3d7LY65zCYMq88JVnWWJsWV0WhW5wIf+UGw="
@@ -4606,6 +5311,26 @@ license = [
 ]
 homepage = "https://github.com/Dherse/codly"
 
+[codly-languages."0.1.10"]
+url = "https://packages.typst.org/preview/codly-languages-0.1.10.tar.gz"
+hash = "sha256-aKt44jNF9+ozbfs6QopwapvfUVH4jmyDrb+Mjr+lkZw="
+typstDeps = []
+description = "A set of language configurations for use with codly"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/swaits/typst-collection"
+
+[codly-languages."0.1.9"]
+url = "https://packages.typst.org/preview/codly-languages-0.1.9.tar.gz"
+hash = "sha256-fzZKPLEPHiwoCpfSmxNNIurf+w3/jhTsXiz8NSM/hyw="
+typstDeps = []
+description = "A set of language configurations for use with codly"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/swaits/typst-collection"
+
 [codly-languages."0.1.8"]
 url = "https://packages.typst.org/preview/codly-languages-0.1.8.tar.gz"
 hash = "sha256-v+EqrNkSqqqajdKhmO1i8n+UFmgJaZ8d0a1MCxGX5Qk="
@@ -4710,6 +5435,27 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[cogsci-conference."0.1.0"]
+url = "https://packages.typst.org/preview/cogsci-conference-0.1.0.tar.gz"
+hash = "sha256-91r9O76QqutjEkng9zNRdc/2ZS686x8rPRRbhn15di0="
+typstDeps = []
+description = "CogSci template for submissions to the Annual Conference of the Cognitive Science Society"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daeh/cogsci-typst-template"
+
+[color-my-agda."0.2.0"]
+url = "https://packages.typst.org/preview/color-my-agda-0.2.0.tar.gz"
+hash = "sha256-us6P+WWFuhLN4kAMMVHfsjkXN+NAQ28DwkKdBDH/ez0="
+typstDeps = []
+description = "Syntax highlight for Agda on Typst"
+license = [
+    "AGPL-3.0-or-later",
+    "MIT",
+]
+homepage = "https://codeberg.org/foxy/color-my-agda"
+
 [color-my-agda."0.1.0"]
 url = "https://packages.typst.org/preview/color-my-agda-0.1.0.tar.gz"
 hash = "sha256-szSNzxC9ffgDOPKC7t/1Ry6+8NnPkhCzGw7gOvncfKA="
@@ -4810,13 +5556,46 @@ license = [
 ]
 homepage = "https://github.com/lkoehl/typst-boxes"
 
-[commute."0.3.0"]
-url = "https://packages.typst.org/preview/commute-0.3.0.tar.gz"
-hash = "sha256-HmdNs0aGWjv76Fa6HvSc6xijfKIyQx/75TT9Ui5Uo04="
-typstDeps = []
-description = "A proof of concept library for commutative diagrams"
+[combo."0.1.0"]
+url = "https://packages.typst.org/preview/combo-0.1.0.tar.gz"
+hash = "sha256-1UDpthlcvojSErLkckLjfRJndNvsQ1zsQcPyH/Q1eu8="
+typstDeps = [
+    "mantys_1_0_2",
+    "tidy_0_4_3",
+]
+description = "An importable library for common combinatorial operations"
 license = [
-    "MIT",
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/micheledusi/Combo"
+
+[community-ostfalia-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/community-ostfalia-thesis-0.1.0.tar.gz"
+hash = "sha256-em8AmALMOvMv3x/XdyTTWOjWAGpwOjlfTbE9ZuQTi1c="
+typstDeps = [
+    "cheq_0_3_0",
+    "codelst_2_0_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "fractusist_0_3_2",
+    "glossarium_0_5_9",
+    "icu-datetime_0_2_0",
+    "muchpdf_0_1_1",
+    "wordometer_0_1_5",
+]
+description = "A thesis template for a bachelors thesis at the Ostfalia University of Applied Sciences, faculty informatics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/shonk-software/community-ostfalia-thesis"
+
+[commute."0.3.0"]
+url = "https://packages.typst.org/preview/commute-0.3.0.tar.gz"
+hash = "sha256-HmdNs0aGWjv76Fa6HvSc6xijfKIyQx/75TT9Ui5Uo04="
+typstDeps = []
+description = "A proof of concept library for commutative diagrams"
+license = [
+    "MIT",
 ]
 homepage = "https://gitlab.com/giacomogallina/commute"
 
@@ -4906,6 +5685,18 @@ license = [
 ]
 homepage = "https://github.com/sitandr/conchord"
 
+[confy."0.1.0"]
+url = "https://packages.typst.org/preview/confy-0.1.0.tar.gz"
+hash = "sha256-YXaqkbSERTy8MXGWNSMFHloL5k1zdgz+5Kuss3vmJNY="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Reusable confusion matrix renderer built on CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ODAncona/confusion-matrix"
+
 [conjak."0.2.3"]
 url = "https://packages.typst.org/preview/conjak-0.2.3.tar.gz"
 hash = "sha256-fkmBeHJwFg9GFov7/H3bco1UqNMZxq4sTkt9Ovx7MLE="
@@ -4968,6 +5759,16 @@ license = [
 ]
 homepage = "https://github.com/kamack38/cram-snap"
 
+[cross-circle."1.0.0"]
+url = "https://packages.typst.org/preview/cross-circle-1.0.0.tar.gz"
+hash = "sha256-6F/9XU2w4VXsBjkeaiIkmPi9Qnifuy/q/vC5tWbfqCU="
+typstDeps = []
+description = "A rather convoluted implementation of cross'n'circle (aka. tic tac toe). Customize it to your hearts content"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-cross-circle"
+
 [crossregex."0.2.0"]
 url = "https://packages.typst.org/preview/crossregex-0.2.0.tar.gz"
 hash = "sha256-5kmjwcOTuNgzuPLBNIQiH8H+81zibkW4v3i7yaCMJIo="
@@ -5074,6 +5875,16 @@ license = [
 ]
 homepage = "https://github.com/DVDTSB/ctheorems"
 
+[ctxjs."0.3.2"]
+url = "https://packages.typst.org/preview/ctxjs-0.3.2.tar.gz"
+hash = "sha256-vkyxCsaEGn8Myhfzk4YGqZxQ9JbBbXxb1S2WaElIW/E="
+typstDeps = []
+description = "Run javascript in contexts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lublak/typst-ctxjs-package"
+
 [ctxjs."0.3.1"]
 url = "https://packages.typst.org/preview/ctxjs-0.3.1.tar.gz"
 hash = "sha256-hozwjG5V7TEOouUe6JgpjEVmxSiImaTIm3M0NNVuj9E="
@@ -5124,6 +5935,18 @@ license = [
 ]
 homepage = "https://github.com/lublak/typst-ctxjs-package"
 
+[ctyp."0.3.0"]
+url = "https://packages.typst.org/preview/ctyp-0.3.0.tar.gz"
+hash = "sha256-sC9FbU5NTC+E9tGsEs4hKq7HW8IrT4gGOTl+hNaAnL0="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "A Typst package for Chinese typography"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hpdell/ctyp"
+
 [ctyp."0.2.0"]
 url = "https://packages.typst.org/preview/ctyp-0.2.0.tar.gz"
 hash = "sha256-QqO/mQ3QIAMFbcwpxm73D4LZIb2jOhGGJSAc9YropD0="
@@ -5228,6 +6051,16 @@ license = [
 ]
 homepage = "https://github.com/philkleer/create-lattes-cv"
 
+[curryst."0.6.0"]
+url = "https://packages.typst.org/preview/curryst-0.6.0.tar.gz"
+hash = "sha256-GrUcjWnjNiMW9mPH+T0CbDYwwk353u87DTszznItDY8="
+typstDeps = []
+description = "Typeset trees of inference rules"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pauladam94/curryst"
+
 [curryst."0.5.1"]
 url = "https://packages.typst.org/preview/curryst-0.5.1.tar.gz"
 hash = "sha256-aDSFHAGqdWYTQzUuwgVtDaprCsFsT+7zt28abBm4QDo="
@@ -5306,6 +6139,16 @@ license = [
 ]
 homepage = "https://github.com/cskeeters/typst-curvly"
 
+[cuti."0.4.0"]
+url = "https://packages.typst.org/preview/cuti-0.4.0.tar.gz"
+hash = "sha256-vAEnoKu6YwHa/YUAkK3DpuuseIU7qrHSEdhSj14a18Y="
+typstDeps = []
+description = "Easily simulate (fake) bold, italic and small capital characters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/csimide/cuti"
+
 [cuti."0.3.0"]
 url = "https://packages.typst.org/preview/cuti-0.3.0.tar.gz"
 hash = "sha256-kjQ0B3nCoPULFU7y3xcXdtry+O5utn2qszw7eiNb/QM="
@@ -5362,6 +6205,26 @@ license = [
 ]
 homepage = "https://github.com/jonaspleyer/cv-soft-and-hard"
 
+[cvssc."0.2.1"]
+url = "https://packages.typst.org/preview/cvssc-0.2.1.tar.gz"
+hash = "sha256-Mu3oPeZx49Sx6Kz3F80lYyy4EDWCMVmHtCdYXW6C5xs="
+typstDeps = []
+description = "Common Vulnerability Scoring System (CVSS) calculator library for Typst. Supports CVSS 2.0, 3.0, 3.1, and 4.0"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/drakeaxelrod/cvssc"
+
+[cvssc."0.2.0"]
+url = "https://packages.typst.org/preview/cvssc-0.2.0.tar.gz"
+hash = "sha256-rCaMk5q5SPBV0uUcHgACdYFliF+husT2jKzifmVP758="
+typstDeps = []
+description = "Common Vulnerability Scoring System (CVSS) calculator library for Typst. Supports CVSS 2.0, 3.0, 3.1, and 4.0"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/drakeaxelrod/cvssc"
+
 [cvssc."0.1.1"]
 url = "https://packages.typst.org/preview/cvssc-0.1.1.tar.gz"
 hash = "sha256-COZzBQ2MqLGKlUlXweYpkERIzC3OE4OUeKNKntQhPpg="
@@ -5536,6 +6399,16 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[dashy-todo."0.1.3"]
+url = "https://packages.typst.org/preview/dashy-todo-0.1.3.tar.gz"
+hash = "sha256-qLB+qdS7FiREB2lI8hw8kFkNkFFWrd1BFkAWdoAR53c="
+typstDeps = []
+description = "A method to display TODOs at the side of the page"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Otto-AA/dashy-todo"
+
 [dashy-todo."0.1.2"]
 url = "https://packages.typst.org/preview/dashy-todo-0.1.2.tar.gz"
 hash = "sha256-tOGjesNbx7KVfv/MWYgakDVfT/xlVizxc2lPhrHDt3c="
@@ -5658,6 +6531,59 @@ license = [
 ]
 homepage = "https://github.com/Jeomhps/datify-core"
 
+[deal-us-tfc-template."1.0.0"]
+url = "https://packages.typst.org/preview/deal-us-tfc-template-1.0.0.tar.gz"
+hash = "sha256-pX7LRdIKJqhMgdPYOg/s0LGGfAe8NSNXa71NsLdbiMY="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_1",
+    "outrageous_0_4_0",
+]
+description = "Template for TFCs at ETSII directed by the DEAL group"
+license = [
+    "MIT-0",
+]
+
+[decasify."0.11.2"]
+url = "https://packages.typst.org/preview/decasify-0.11.2.tar.gz"
+hash = "sha256-g9eDNYechHYxpXb0GQCGTMbJ42pHDL0C9wtoUuQaX94="
+typstDeps = []
+description = "Locale and style-guide aware text casing functions for natural language prose"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/alerque/decasify"
+
+[decasify."0.11.1"]
+url = "https://packages.typst.org/preview/decasify-0.11.1.tar.gz"
+hash = "sha256-t2YBUtR4NNeev/uzgS6T7wk8hgvu8FYn2GLi0RY02GI="
+typstDeps = []
+description = "Locale and style-guide aware text casing functions for natural language prose"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/alerque/decasify"
+
+[decasify."0.11.0"]
+url = "https://packages.typst.org/preview/decasify-0.11.0.tar.gz"
+hash = "sha256-gu7j+XnbQbrIS1XVa1HHt3wWOiN8H/IxCLXML8Gy1RI="
+typstDeps = []
+description = "Locale and style-guide aware text casing functions for natural language prose"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/alerque/decasify"
+
+[decasify."0.10.2"]
+url = "https://packages.typst.org/preview/decasify-0.10.2.tar.gz"
+hash = "sha256-w3NTlt1CsroFqkcuTRyEAz7MQYIPTTz1mZpLyNw6Jq4="
+typstDeps = []
+description = "Locale and style-guide aware text casing functions for natural language prose"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/alerque/decasify"
+
 [decasify."0.10.1"]
 url = "https://packages.typst.org/preview/decasify-0.10.1.tar.gz"
 hash = "sha256-qW5gjrNSaK8xU9JIs1NxE2Bj1yB7g1WyHTR1bc3FlR0="
@@ -5855,6 +6781,16 @@ license = [
 ]
 homepage = "https://github.com/Otto-AA/definitely-not-tuw-thesis"
 
+[delegis."0.4.0"]
+url = "https://packages.typst.org/preview/delegis-0.4.0.tar.gz"
+hash = "sha256-2K5uz7EdswQPndM8iHhINPRreMyO6r2cJIJntG3ZomY="
+typstDeps = []
+description = "A package and template for drafting legislative content in a German-style structuring, such as for bylaws, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wuespace/delegis"
+
 [delegis."0.3.0"]
 url = "https://packages.typst.org/preview/delegis-0.3.0.tar.gz"
 hash = "sha256-NoMAAYxznL32LJ8dBsfSnCeM/huXx9HiL50DP7zoVbY="
@@ -5895,6 +6831,26 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/delimitizer"
 
+[derive-it."1.1.0"]
+url = "https://packages.typst.org/preview/derive-it-1.1.0.tar.gz"
+hash = "sha256-ABL8VKQrqghhh1NNfqUt4ZbUcwlF0/YZvzvgLR5svH8="
+typstDeps = []
+description = "Simple functions for creating fitch-style natural deduction proofs and derivations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/0rphee/derive-it"
+
+[derive-it."1.0.0"]
+url = "https://packages.typst.org/preview/derive-it-1.0.0.tar.gz"
+hash = "sha256-bWzABEx3fJ8C8Tqw42Msm8YbFzuA4vD+zZQzDEWLt5M="
+typstDeps = []
+description = "Simple functions for creating fitch-style natural deduction proofs and derivations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/0rphee/derive-it"
+
 [derive-it."0.1.3"]
 url = "https://packages.typst.org/preview/derive-it-0.1.3.tar.gz"
 hash = "sha256-HLNiQYeh55Kh1Kz5H/+/8LTAEG24zkI6XdAT/41Pw18="
@@ -6107,6 +7063,16 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/diagraph-layout.git"
 
+[diatypst."0.8.0"]
+url = "https://packages.typst.org/preview/diatypst-0.8.0.tar.gz"
+hash = "sha256-vIysNePgWDTP8dpeaJUG5HjD/DbDp66z2Uv8mw3cQkE="
+typstDeps = []
+description = "easy slides in typst - sensible defaults, easy syntax, well styled"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/skriptum/Diatypst"
+
 [diatypst."0.7.1"]
 url = "https://packages.typst.org/preview/diatypst-0.7.1.tar.gz"
 hash = "sha256-OPTOQ/VJ2oKaanPY22Y2b9UX7Sb1PtMWXiuzP+J7eiQ="
@@ -6461,6 +7427,18 @@ license = [
 ]
 homepage = "https://github.com/monaqa/typst-easytable"
 
+[echarm."0.3.1"]
+url = "https://packages.typst.org/preview/echarm-0.3.1.tar.gz"
+hash = "sha256-h9vnpZUI8IpXk7gQEMnNAc7wZc1v08airX//2GYb3+U="
+typstDeps = [
+    "ctxjs_0_3_2",
+]
+description = "Run echarts in typst with the use of CtxJS"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lublak/typst-echarm-package"
+
 [echarm."0.3.0"]
 url = "https://packages.typst.org/preview/echarm-0.3.0.tar.gz"
 hash = "sha256-15yGdTrYH7/qpo+3QYuKbYiTMlAfhkhSwcvun2Axe9U="
@@ -6521,6 +7499,18 @@ license = [
 ]
 homepage = "https://github.com/lublak/typst-echarm-package"
 
+[ecnu-math-hwk."0.1.0"]
+url = "https://packages.typst.org/preview/ecnu-math-hwk-0.1.0.tar.gz"
+hash = "sha256-HusKl6SfN0bnb5i52YMn/xonxwdy8sBpwFwHfOi5XeM="
+typstDeps = [
+    "itemize_0_1_2",
+]
+description = "ECNU 作业解答模板 推荐是 Problem-Solution/Proof 的形式"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/syqwq-OMG/ecnu-math-hwk"
+
 [edgeframe."0.1.0"]
 url = "https://packages.typst.org/preview/edgeframe-0.1.0.tar.gz"
 hash = "sha256-AVXSce2K+PcxHjtkm3PEChbsDIISnOqZmbA4Yl6i/J4="
@@ -6592,6 +7582,22 @@ license = [
 ]
 homepage = "https://github.com/jmigual/typst-efilrst"
 
+[efter-plugget."0.1.1"]
+url = "https://packages.typst.org/preview/efter-plugget-0.1.1.tar.gz"
+hash = "sha256-s3NikgrOMW1lQpdPazfRAm6yNY+jujrxsj+AggDw7Dw="
+typstDeps = [
+    "cellpress-unofficial_0_1_0",
+    "hallon_0_1_2",
+    "latex-lookalike_0_1_4",
+    "nth_1_0_1",
+    "smartaref_0_1_0",
+]
+description = "Lab report, essay and exam template for Typst"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/mewmew/efter-plugget"
+
 [efter-plugget."0.1.0"]
 url = "https://packages.typst.org/preview/efter-plugget-0.1.0.tar.gz"
 hash = "sha256-fH8lLnbxSV4521N+zjDIqQMOqZnqeqVFWBodVkhWlX4="
@@ -6608,6 +7614,31 @@ license = [
 ]
 homepage = "https://github.com/mewmew/efter-plugget"
 
+[eggs."0.3.0"]
+url = "https://packages.typst.org/preview/eggs-0.3.0.tar.gz"
+hash = "sha256-ZuYoi0GEhgaSGwZAElTnZOcn8mJOScvollaCthXMBUY="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
+[eggs."0.2.0"]
+url = "https://packages.typst.org/preview/eggs-0.2.0.tar.gz"
+hash = "sha256-8iL97V73ECYIFPW36Tdb3xACP0n22u5JET8gJT5Cx6w="
+typstDeps = [
+    "eggs_0_1_0",
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
 [eggs."0.1.0"]
 url = "https://packages.typst.org/preview/eggs-0.1.0.tar.gz"
 hash = "sha256-e+giwCf/rFnzqeI/aSKh/oMZILsPUn2Wdrb5UCdQoD8="
@@ -6718,6 +7749,19 @@ license = [
 ]
 homepage = "https://github.com/PgBiel/elembic"
 
+[elsearticle."1.1.0"]
+url = "https://packages.typst.org/preview/elsearticle-1.1.0.tar.gz"
+hash = "sha256-ITobj77nTaOqJwmOaMJiEEcqLzwUYPsiDowmav0jCZc="
+typstDeps = [
+    "equate_0_3_2",
+    "subpar_0_2_2",
+]
+description = "Conversion of the LaTeX elsearticle.cls"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/elsearticle"
+
 [elsearticle."1.0.0"]
 url = "https://packages.typst.org/preview/elsearticle-1.0.0.tar.gz"
 hash = "sha256-kZx2W3DAgUkPL04zkXldX1svczlqVhGFYhdMFrCQGc0="
@@ -6889,6 +7933,18 @@ license = [
     "GPL-3.0-or-later",
 ]
 
+[energy-dia."0.1.0"]
+url = "https://packages.typst.org/preview/energy-dia-0.1.0.tar.gz"
+hash = "sha256-LlYK9L8tNKPrpBIe8l0Pmzgmc9wm+IWTsPIqdWgkrXM="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Create atomic, molecular, and band structure energy diagrams"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/pawawa-pururun/energy-dia"
+
 [enja-bib."0.1.0"]
 url = "https://packages.typst.org/preview/enja-bib-0.1.0.tar.gz"
 hash = "sha256-JJNYAVj8FM+rf8EpjHiF3sPSjDKIjTn5UpDZ1Qqe5yI="
@@ -6909,6 +7965,18 @@ license = [
 ]
 homepage = "https://github.com/leana8959/univ-rennes.typ"
 
+[ens-rennes-presentation."0.1.0"]
+url = "https://packages.typst.org/preview/ens-rennes-presentation-0.1.0.tar.gz"
+hash = "sha256-XwLSj23Y3HTgCQbe7Soq0Ll877O2u2ndMDqAz8INZ1Y="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Slides theme respecting the ENS Rennes graphical chart"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zacharie-moughanim/ens-rennes-presentation"
+
 [enseeiht-internship-report."0.1.0"]
 url = "https://packages.typst.org/preview/enseeiht-internship-report-0.1.0.tar.gz"
 hash = "sha256-jukEUSPLrDtLV5JtPlsvHeti6R/KF3/kY3sN+dYFkQs="
@@ -6938,6 +8006,16 @@ license = [
 ]
 homepage = "https://gitlab.com/netzwerk2/epsilon"
 
+[eqalc."0.1.4"]
+url = "https://packages.typst.org/preview/eqalc-0.1.4.tar.gz"
+hash = "sha256-hwi/xzhr3SR8OSuOcqigkaUlvrqZOAL83+Yu990CizA="
+typstDeps = []
+description = "Convert math equations to functions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/7ijme/eqalc"
+
 [eqalc."0.1.3"]
 url = "https://packages.typst.org/preview/eqalc-0.1.3.tar.gz"
 hash = "sha256-8m31R/YQmCJTp3QC7czxIHvELcocZWLkcLgaZw5aYAk="
@@ -7038,6 +8116,21 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-equate"
 
+[ergo."0.2.0"]
+url = "https://packages.typst.org/preview/ergo-0.2.0.tar.gz"
+hash = "sha256-NPDvWTXjBIaT8A6BMnn4TdseuuIUGwtYEfLhYj+KAh0="
+typstDeps = [
+    "cetz_0_4_0",
+    "fletcher_0_5_4",
+    "lovelace_0_3_0",
+    "physica_0_9_5",
+]
+description = "Customizable environments for note taking and homework assignments, designed for students in math, CS and physics"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/EsotericSquishyy/ergo"
+
 [ergo."0.1.1"]
 url = "https://packages.typst.org/preview/ergo-0.1.1.tar.gz"
 hash = "sha256-/ZnVEa9Zbl+bpnC54sJJBmGpzPJKYmAG0pZy+YRgABU="
@@ -7076,7 +8169,7 @@ description = "A brainfuck implementation in pure Typst"
 license = [
     "MIT",
 ]
-homepage = "https://github.com/Thumuss/brainfuck"
+homepage = "git@github.com:Thumuss/brainfuck.git"
 
 [etykett."0.1.1"]
 url = "https://packages.typst.org/preview/etykett-0.1.1.tar.gz"
@@ -7293,39 +8386,39 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezchem.git"
 
-[ezexam."0.1.8"]
-url = "https://packages.typst.org/preview/ezexam-0.1.8.tar.gz"
-hash = "sha256-ejNg3UWMwpzUTEni/kcNnx4CAC46qJsW/X69anAGlTY="
+[ezexam."0.2.4"]
+url = "https://packages.typst.org/preview/ezexam-0.2.4.tar.gz"
+hash = "sha256-O6MNmMigoMI0ZAKiRKJE+pJJy/dQCTnoippWnFjTLYM="
 typstDeps = []
-description = "A exam and handouts template inspired by the LaTeX package exam-zh"
+description = "An exam template inspired by the LaTeX package exam-zh and also can make handouts"
 license = [
     "MIT",
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
-[ezexam."0.1.7"]
-url = "https://packages.typst.org/preview/ezexam-0.1.7.tar.gz"
-hash = "sha256-KLW2DnNGh6NL1w568Lzh4GP/Mvh8xBwxeP1OeE2Diyg="
+[ezexam."0.2.3"]
+url = "https://packages.typst.org/preview/ezexam-0.2.3.tar.gz"
+hash = "sha256-5jRptaQzgTjuhkIBxILvKs1SXUJHc4qTZRcqu++clkU="
 typstDeps = []
-description = "A exam and handouts template inspired by the LaTeX package exam-zh"
+description = "An exam template inspired by the LaTeX package exam-zh and also can make handouts"
 license = [
     "MIT",
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
-[ezexam."0.1.6"]
-url = "https://packages.typst.org/preview/ezexam-0.1.6.tar.gz"
-hash = "sha256-FntbC7PBRwz7r+Qeb4lt6L43lunA6Y3WniNUKKzcI3Q="
+[ezexam."0.2.2"]
+url = "https://packages.typst.org/preview/ezexam-0.2.2.tar.gz"
+hash = "sha256-RwxFyEK5CIjZAq/6JkVbeCvLlSjxJUMWQpQPkLLp5AM="
 typstDeps = []
-description = "A exam and handouts template inspired by the LaTeX package exam-zh"
+description = "A exam template inspired by the LaTeX package exam-zh. one more thing is can make handouts"
 license = [
     "MIT",
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
-[ezexam."0.1.5"]
-url = "https://packages.typst.org/preview/ezexam-0.1.5.tar.gz"
-hash = "sha256-I6FdclhhnoGxS5fpR9XivrmMz+HKVFtpun3TLZN4Ygg="
+[ezexam."0.2.1"]
+url = "https://packages.typst.org/preview/ezexam-0.2.1.tar.gz"
+hash = "sha256-nV1FSse4wENZCGepDVPFSCdAM3RmtkNN+tPhU8MpJ8o="
 typstDeps = []
 description = "A exam and handouts template inspired by the LaTeX package exam-zh"
 license = [
@@ -7333,19 +8426,79 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
-[ezexam."0.1.4"]
-url = "https://packages.typst.org/preview/ezexam-0.1.4.tar.gz"
-hash = "sha256-XxwPswQ+2VQJWxRC2DT+Sup2IljH/+naCCyQ20k/KD0="
+[ezexam."0.2.0"]
+url = "https://packages.typst.org/preview/ezexam-0.2.0.tar.gz"
+hash = "sha256-XePso1gmu9Tj8OhAIdhziQGnzTEdorKNbIgGCQT/bJQ="
 typstDeps = []
-description = "A exam and lecture notes template inspired by the LaTeX package exam-zh"
+description = "A exam and handouts template inspired by the LaTeX package exam-zh"
 license = [
     "MIT",
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
-[ezexam."0.1.3"]
-url = "https://packages.typst.org/preview/ezexam-0.1.3.tar.gz"
-hash = "sha256-8W2bGo2wRZonlIGUsAebqC59pUtsN4vzNwx2dugnwy8="
+[ezexam."0.1.9"]
+url = "https://packages.typst.org/preview/ezexam-0.1.9.tar.gz"
+hash = "sha256-DdF1wQZBwaxB3/Rzc/x5saK+E2Hp1OSgpXJt4clfYQM="
+typstDeps = []
+description = "A exam and handouts template inspired by the LaTeX package exam-zh"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
+[ezexam."0.1.8"]
+url = "https://packages.typst.org/preview/ezexam-0.1.8.tar.gz"
+hash = "sha256-ejNg3UWMwpzUTEni/kcNnx4CAC46qJsW/X69anAGlTY="
+typstDeps = []
+description = "A exam and handouts template inspired by the LaTeX package exam-zh"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
+[ezexam."0.1.7"]
+url = "https://packages.typst.org/preview/ezexam-0.1.7.tar.gz"
+hash = "sha256-KLW2DnNGh6NL1w568Lzh4GP/Mvh8xBwxeP1OeE2Diyg="
+typstDeps = []
+description = "A exam and handouts template inspired by the LaTeX package exam-zh"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
+[ezexam."0.1.6"]
+url = "https://packages.typst.org/preview/ezexam-0.1.6.tar.gz"
+hash = "sha256-FntbC7PBRwz7r+Qeb4lt6L43lunA6Y3WniNUKKzcI3Q="
+typstDeps = []
+description = "A exam and handouts template inspired by the LaTeX package exam-zh"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
+[ezexam."0.1.5"]
+url = "https://packages.typst.org/preview/ezexam-0.1.5.tar.gz"
+hash = "sha256-I6FdclhhnoGxS5fpR9XivrmMz+HKVFtpun3TLZN4Ygg="
+typstDeps = []
+description = "A exam and handouts template inspired by the LaTeX package exam-zh"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
+[ezexam."0.1.4"]
+url = "https://packages.typst.org/preview/ezexam-0.1.4.tar.gz"
+hash = "sha256-XxwPswQ+2VQJWxRC2DT+Sup2IljH/+naCCyQ20k/KD0="
+typstDeps = []
+description = "A exam and lecture notes template inspired by the LaTeX package exam-zh"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
+[ezexam."0.1.3"]
+url = "https://packages.typst.org/preview/ezexam-0.1.3.tar.gz"
+hash = "sha256-8W2bGo2wRZonlIGUsAebqC59pUtsN4vzNwx2dugnwy8="
 typstDeps = []
 description = "A test paper and lecture notes template inspired by the LaTeX package exam-zh"
 license = [
@@ -7467,6 +8620,18 @@ license = [
 ]
 homepage = "https://github.com/leiserfg/fervojo"
 
+[fh-joanneum-iit-thesis."2.3.0"]
+url = "https://packages.typst.org/preview/fh-joanneum-iit-thesis-2.3.0.tar.gz"
+hash = "sha256-CRQbAQpBxZxpkOlbZQxK7psZDoC/df58t150Y8B0r7o="
+typstDeps = [
+    "glossarium_0_5_9",
+]
+description = "BA or MA thesis at FH JOANNEUM"
+license = [
+    "MIT",
+]
+homepage = "https://git-iit.fh-joanneum.at/oss/thesis-template"
+
 [fh-joanneum-iit-thesis."2.2.0"]
 url = "https://packages.typst.org/preview/fh-joanneum-iit-thesis-2.2.0.tar.gz"
 hash = "sha256-p/7AqeKKolUCKpn46uxFKKuOCZZyjfYub8jZGEYaJHQ="
@@ -7572,6 +8737,18 @@ license = [
 ]
 homepage = "https://github.com/gauthamrmn/fibber"
 
+[fine-lncs."0.3.0"]
+url = "https://packages.typst.org/preview/fine-lncs-0.3.0.tar.gz"
+hash = "sha256-NCbv7zaGp/2ECEG41d9x1WbyGTplRSX4OttVtpEksx8="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "An Springer's Lecture Notes in Computer Science (LNCS) styled template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jozott00/typst-fine-lncs"
+
 [fine-lncs."0.2.0"]
 url = "https://packages.typst.org/preview/fine-lncs-0.2.0.tar.gz"
 hash = "sha256-9DgBvyZHmVHPpsU8HxqZuKVceKRkO+WqJlxToHGKKv8="
@@ -8085,6 +9262,16 @@ license = [
 ]
 homepage = "https://github.com/MultisampledNight/flow"
 
+[flow-way."0.1.0"]
+url = "https://packages.typst.org/preview/flow-way-0.1.0.tar.gz"
+hash = "sha256-vsm19dHTTdWN5qRd0r/z28opU1qyD0y/0SChNbpIfXU="
+typstDeps = []
+description = "A simple Typst template for creating awesome notes and documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fexh10/flow-way"
+
 [flyingcircus."3.3.0"]
 url = "https://packages.typst.org/preview/flyingcircus-3.3.0.tar.gz"
 hash = "sha256-lOCr2yWHFdGlshaSRh67W+OAAu/6HPfl3j34V28eKc8="
@@ -8221,6 +9408,31 @@ license = [
 ]
 homepage = "https://github.com/duskmoon314/typst-fontawesome"
 
+[formal."0.1.0"]
+url = "https://packages.typst.org/preview/formal-0.1.0.tar.gz"
+hash = "sha256-OaJGUsIntg35UNeq0qYlDnjlPxE4HoGeT8RpYpBi4o0="
+typstDeps = [
+    "colorful-boxes_1_4_3",
+    "fontawesome_0_6_0",
+    "lilaq_0_5_0",
+    "physica_0_9_6",
+]
+description = "Elegant documents for academic and professional use"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vsheg/formal"
+
+[formalettre."0.3.0"]
+url = "https://packages.typst.org/preview/formalettre-0.3.0.tar.gz"
+hash = "sha256-ju6auj7eEcoMav4FOOr44aymHwCLdkeHMX/OGHVM7Eo="
+typstDeps = []
+description = "French formal letter template"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://github.com/Brndan/lettre"
+
 [formalettre."0.2.0"]
 url = "https://packages.typst.org/preview/formalettre-0.2.0.tar.gz"
 hash = "sha256-JPOTl+Gwdlpma58BMRQWv/v5vOHnvrqG3Kgsp3S7u5k="
@@ -8429,6 +9641,18 @@ license = [
 ]
 homepage = "https://github.com/marc-thieme/frame-it"
 
+[free-cv."1.0.0"]
+url = "https://packages.typst.org/preview/free-cv-1.0.0.tar.gz"
+hash = "sha256-xcW74X+VzfOZ4XxIzy3npTt6nuggDNgzpRVHfW6X8xE="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "Spacious and colorful CV using YAML and fontawesome"
+license = [
+    "AGPL-3.0-only",
+]
+homepage = "https://github.com/Freezy727/freeCV"
+
 [friendly-polylux."0.1.0"]
 url = "https://packages.typst.org/preview/friendly-polylux-0.1.0.tar.gz"
 hash = "sha256-mgOwl7b2nkmvW5dtDpuoZih1AAWqgCB5S1QRcevtftU="
@@ -8715,6 +9939,30 @@ license = [
 ]
 homepage = "https://github.com/connortwiegand/game-theoryst"
 
+[gantty."0.5.1"]
+url = "https://packages.typst.org/preview/gantty-0.5.1.tar.gz"
+hash = "sha256-ArnrCprU21Q+lrqfTnoNMAFyw+X2XPtaPCEjwFZhOxM="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Create gantt charts using datetimes"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://gitlab.com/john_t/typst-gantty"
+
+[gantty."0.5.0"]
+url = "https://packages.typst.org/preview/gantty-0.5.0.tar.gz"
+hash = "sha256-mugUfQy5C7c/y8pac2qsjdXBBj+nk8eNn97NQfh1ZoQ="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Create gantt charts using datetimes"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://gitlab.com/john_t/typst-gantty"
+
 [gantty."0.4.0"]
 url = "https://packages.typst.org/preview/gantty-0.4.0.tar.gz"
 hash = "sha256-ySsKh1/9wrrAnUFGIW/x+MqtYxcRsRgJYavf5RIEp44="
@@ -8966,6 +10214,22 @@ license = [
 ]
 homepage = "https://github.com/elegaanz/georges-yetyp"
 
+[gibz-script."0.1.0"]
+url = "https://packages.typst.org/preview/gibz-script-0.1.0.tar.gz"
+hash = "sha256-EeO7J3h6bv3HWPRPIZ6cC5dIIAq0HCHqIqP+FXkjUcA="
+typstDeps = [
+    "ccicons_1_0_1",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "hydra_0_6_2",
+    "octique_0_1_1",
+]
+description = "Template and components (tasks, hints, supplementary, code box) with DE/EN i18n and a clean flat API to be used at GIBZ for creating teaching materials"
+license = [
+    "MIT-0",
+]
+homepage = "https://gitlab.com/GIBZ/public/typst-template"
+
 [gloat."0.1.0"]
 url = "https://packages.typst.org/preview/gloat-0.1.0.tar.gz"
 hash = "sha256-n+56p2NjXlfa07rW0L4hNaH9nh6ATMBytQqZuS5RbU4="
@@ -9226,6 +10490,18 @@ license = [
 ]
 homepage = "https://github.com/slashformotion/glossarium"
 
+[glossy."0.9.0"]
+url = "https://packages.typst.org/preview/glossy-0.9.0.tar.gz"
+hash = "sha256-D77rwxgS1egHMYbqXUgSTkryvQyKzHtQ/Dahyeb6KiE="
+typstDeps = [
+    "valkyrie_0_2_2",
+]
+description = "A very simple glossary system with easily customizable output"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/swaits/typst-collection"
+
 [glossy."0.8.0"]
 url = "https://packages.typst.org/preview/glossy-0.8.0.tar.gz"
 hash = "sha256-7vhOwDSgwHCLwZ2h2MNn7dRYlyhCdB9rxG58SDunBBs="
@@ -9897,6 +11173,16 @@ license = [
 ]
 homepage = "https://github.com/34j/typst-hagakiii"
 
+[hallon."0.1.3"]
+url = "https://packages.typst.org/preview/hallon-0.1.3.tar.gz"
+hash = "sha256-9kcl4hljULasqs0HIg3aRotQXLsnuFySehrROqCNOio="
+typstDeps = []
+description = "Utility functions for Typst"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/mewmew/hallon-typ"
+
 [hallon."0.1.2"]
 url = "https://packages.typst.org/preview/hallon-0.1.2.tar.gz"
 hash = "sha256-SkgRu6hERjq7PAcOS9wfJJzzEFe1bcQWk4NoffonDKU="
@@ -9947,6 +11233,26 @@ license = [
 ]
 homepage = "https://github.com/TestTimothy/Typst-HamNoSys"
 
+[hand-in."1.1.0"]
+url = "https://packages.typst.org/preview/hand-in-1.1.0.tar.gz"
+hash = "sha256-haEkjyUZGawiyVbUNkf6t56drVej5hGobKJpsOJUHuA="
+typstDeps = []
+description = "Clean and minimalist assignment"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mkorje/typst-hand-in"
+
+[hand-in."1.0.1"]
+url = "https://packages.typst.org/preview/hand-in-1.0.1.tar.gz"
+hash = "sha256-e8nMBNcT/tNttKSoaQ55nLFTWobNTRW2cN3ZIQ9uYKU="
+typstDeps = []
+description = "Clean and minimalist assignment"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mkorje/typst-hand-in"
+
 [hand-in."1.0.0"]
 url = "https://packages.typst.org/preview/hand-in-1.0.0.tar.gz"
 hash = "sha256-c7xX5I3AImc7cWhxtLhsHa3EOx5zNAq4Tlqtn/DV5EM="
@@ -9976,6 +11282,16 @@ license = [
     "MIT",
 ]
 
+[hannes-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/hannes-thesis-0.1.0.tar.gz"
+hash = "sha256-MVv9O8FR6jJGQ6nNJjnwkNz8Lj+CC9bThWHZ6zsdkac="
+typstDeps = []
+description = "An academic template, designed for final reports, Bachelor theses, and Master theses"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/hannesknoll/hannes-thesis"
+
 [hanzi-calligraphy."0.1.0"]
 url = "https://packages.typst.org/preview/hanzi-calligraphy-0.1.0.tar.gz"
 hash = "sha256-fWpqyCuAZkmK/YY0qVGL4ohbjo2d6gn/Ot60tQj49aE="
@@ -10046,6 +11362,36 @@ license = [
 ]
 homepage = "https://github.com/Moelf/harvard-gsas-thesis-oat"
 
+[haw-hamburg."0.8.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-0.8.0.tar.gz"
+hash = "sha256-JsZ4N39fNCWXH6gvAjUcnyNMTwqFh7X1tFL+CmTX/90="
+typstDeps = []
+description = "Unofficial template for writing a report or thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg."0.7.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-0.7.0.tar.gz"
+hash = "sha256-2MiO5v+IUyhtlFRbJan9F0j1mzUy3wn0XHuAhzPQZLM="
+typstDeps = []
+description = "Unofficial template for writing a report or thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg."0.6.2"]
+url = "https://packages.typst.org/preview/haw-hamburg-0.6.2.tar.gz"
+hash = "sha256-wzKZ0SlgZDtgjNwXVgnomnEAdUTQPaaA4HNrcajXZqE="
+typstDeps = []
+description = "Unofficial template for writing a report or thesis in the HAW Hamburg department of Computer Science design"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg."0.6.1"]
 url = "https://packages.typst.org/preview/haw-hamburg-0.6.1.tar.gz"
 hash = "sha256-x/C4y3iCQugH81bEUUK+0OyZA3l1hRoVSzWeTa6zMDE="
@@ -10151,6 +11497,45 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-bachelor-thesis."0.8.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.8.0.tar.gz"
+hash = "sha256-QWroWPaeYzwinpD5xqloIKkm/m6XnDP6lDr08mU1CpA="
+typstDeps = [
+    "glossarium_0_5_8",
+    "haw-hamburg_0_8_0",
+]
+description = "Unofficial template for writing a bachelor-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg-bachelor-thesis."0.7.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.7.0.tar.gz"
+hash = "sha256-rvjYM+sOMaiC8zw82c+T8YS2v6Ofa2+hZ1fr4+S4+5w="
+typstDeps = [
+    "glossarium_0_5_8",
+    "haw-hamburg_0_7_0",
+]
+description = "Unofficial template for writing a bachelor-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg-bachelor-thesis."0.6.2"]
+url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.6.2.tar.gz"
+hash = "sha256-VC1lI10WBivpsYKvVbV4fH5FuvkUezOKHMmHKRDBcPM="
+typstDeps = [
+    "glossarium_0_5_8",
+    "haw-hamburg_0_6_2",
+]
+description = "Unofficial template for writing a bachelor-thesis in the HAW Hamburg department of Computer Science design"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-bachelor-thesis."0.6.1"]
 url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.6.1.tar.gz"
 hash = "sha256-jbUnnOt0TODnD3Deh6zvIbswpaRP/fEQ0JxqtWTqUu8="
@@ -10255,6 +11640,45 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-master-thesis."0.8.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.8.0.tar.gz"
+hash = "sha256-XydE5/9Exiy8PWC8DmnxnIVWBCwK2hIvw4b2mEaaeBM="
+typstDeps = [
+    "glossarium_0_5_8",
+    "haw-hamburg_0_8_0",
+]
+description = "Unofficial template for writing a master-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg-master-thesis."0.7.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.7.0.tar.gz"
+hash = "sha256-5wU9k4VB5Z0Rgx8EKAgE1t8xKGbRgCx3cJs2JKc9MJQ="
+typstDeps = [
+    "glossarium_0_5_8",
+    "haw-hamburg_0_7_0",
+]
+description = "Unofficial template for writing a master-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg-master-thesis."0.6.2"]
+url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.6.2.tar.gz"
+hash = "sha256-dMLn2egV03Fl+2tgkXIF06bTsi6dbxrRFRSRM2topa0="
+typstDeps = [
+    "glossarium_0_5_8",
+    "haw-hamburg_0_6_2",
+]
+description = "Unofficial template for writing a master-thesis in the HAW Hamburg department of Computer Science design"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-master-thesis."0.6.1"]
 url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.6.1.tar.gz"
 hash = "sha256-ShHUj4JxP30JF2KDN7KiuDbRC7Rkmp263gTsgiv+ydM="
@@ -10359,38 +11783,38 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
-[haw-hamburg-report."0.6.1"]
-url = "https://packages.typst.org/preview/haw-hamburg-report-0.6.1.tar.gz"
-hash = "sha256-ADv7KuOYNegyKwBxKhvi3DZoJ2MvjfMDmngSzIr3dHU="
+[haw-hamburg-report."0.8.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.8.0.tar.gz"
+hash = "sha256-RvkyaqEqb6NK2OmtFvcpjcVhZiBxdV49VyZ0WpzXtcY="
 typstDeps = [
     "glossarium_0_5_8",
-    "haw-hamburg_0_6_1",
+    "haw-hamburg_0_8_0",
 ]
-description = "Unofficial template for writing a report in the HAW Hamburg department of Computer Science design"
+description = "Unofficial template for writing a report in the HAW Hamburg Faculty of Computer Science and Digital Society style"
 license = [
     "MIT",
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
-[haw-hamburg-report."0.6.0"]
-url = "https://packages.typst.org/preview/haw-hamburg-report-0.6.0.tar.gz"
-hash = "sha256-ilJne1VLW2RzqatnJpP9f2Ziy5yGqovkRX+DrW10xFw="
+[haw-hamburg-report."0.7.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.7.0.tar.gz"
+hash = "sha256-siHHQQEtLGD59m5LB9fs45yffTQQoWqeBAOMVTbQPZA="
 typstDeps = [
     "glossarium_0_5_8",
-    "haw-hamburg_0_6_0",
+    "haw-hamburg_0_7_0",
 ]
-description = "Unofficial template for writing a report in the HAW Hamburg department of Computer Science design"
+description = "Unofficial template for writing a report in the HAW Hamburg Faculty of Computer Science and Digital Society style"
 license = [
     "MIT",
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
-[haw-hamburg-report."0.5.1"]
-url = "https://packages.typst.org/preview/haw-hamburg-report-0.5.1.tar.gz"
-hash = "sha256-wKWew9SRGfaI1bvZ2HUGsIGNUWWS9Jc2DydoEs+4i9k="
+[haw-hamburg-report."0.6.2"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.6.2.tar.gz"
+hash = "sha256-IeFxzaOc7Iwa4loMUOSi5oNJMm2QgnVb3Kj/WTbZv0Q="
 typstDeps = [
-    "glossarium_0_5_3",
-    "haw-hamburg_0_5_1",
+    "glossarium_0_5_8",
+    "haw-hamburg_0_6_2",
 ]
 description = "Unofficial template for writing a report in the HAW Hamburg department of Computer Science design"
 license = [
@@ -10398,10 +11822,49 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
-[haw-hamburg-report."0.5.0"]
-url = "https://packages.typst.org/preview/haw-hamburg-report-0.5.0.tar.gz"
-hash = "sha256-CNG1/pXFaXwqDrtPbCkpKDtg8HfdIODNxix4W0zkS/s="
-typstDeps = [
+[haw-hamburg-report."0.6.1"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.6.1.tar.gz"
+hash = "sha256-ADv7KuOYNegyKwBxKhvi3DZoJ2MvjfMDmngSzIr3dHU="
+typstDeps = [
+    "glossarium_0_5_8",
+    "haw-hamburg_0_6_1",
+]
+description = "Unofficial template for writing a report in the HAW Hamburg department of Computer Science design"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg-report."0.6.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.6.0.tar.gz"
+hash = "sha256-ilJne1VLW2RzqatnJpP9f2Ziy5yGqovkRX+DrW10xFw="
+typstDeps = [
+    "glossarium_0_5_8",
+    "haw-hamburg_0_6_0",
+]
+description = "Unofficial template for writing a report in the HAW Hamburg department of Computer Science design"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg-report."0.5.1"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.5.1.tar.gz"
+hash = "sha256-wKWew9SRGfaI1bvZ2HUGsIGNUWWS9Jc2DydoEs+4i9k="
+typstDeps = [
+    "glossarium_0_5_3",
+    "haw-hamburg_0_5_1",
+]
+description = "Unofficial template for writing a report in the HAW Hamburg department of Computer Science design"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg-report."0.5.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.5.0.tar.gz"
+hash = "sha256-CNG1/pXFaXwqDrtPbCkpKDtg8HfdIODNxix4W0zkS/s="
+typstDeps = [
     "glossarium_0_5_3",
     "haw-hamburg_0_5_0",
 ]
@@ -10503,6 +11966,26 @@ license = [
 ]
 homepage = "https://github.com/hei-templates/hei-synd-report"
 
+[hei-synd-thesis."0.2.3"]
+url = "https://packages.typst.org/preview/hei-synd-thesis-0.2.3.tar.gz"
+hash = "sha256-KoYYcw2W3RZreVymiDFMM71GvpUmtZle/lZWbG8q+t8="
+typstDeps = [
+    "cheq_0_3_0",
+    "codelst_2_0_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "fractusist_0_3_2",
+    "glossarium_0_5_9",
+    "icu-datetime_0_2_0",
+    "muchpdf_0_1_1",
+    "wordometer_0_1_5",
+]
+description = "A thesis template tailored to the Systems Engineering (Synd) program at the HEI-Vs School of Engineering, Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hei-templates/hei-synd-thesis"
+
 [hei-synd-thesis."0.2.2"]
 url = "https://packages.typst.org/preview/hei-synd-thesis-0.2.2.tar.gz"
 hash = "sha256-2NhNKIdJIFpWUyb9el7WzPvagXTm9Pwm16a07kBBySA="
@@ -10589,6 +12072,18 @@ license = [
 ]
 homepage = "https://github.com/hei-templates/hei-synd-thesis"
 
+[herodot."0.3.0"]
+url = "https://packages.typst.org/preview/herodot-0.3.0.tar.gz"
+hash = "sha256-fOlwl0hmDkTd17T7m+UHYmUCoDzO5TwYgLcOBd3MCpk="
+typstDeps = [
+    "cetz_0_4_1",
+]
+description = "A package for making linear timelines, inspired by chronology"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/gnist-dev/herodot"
+
 [herodot."0.2.0"]
 url = "https://packages.typst.org/preview/herodot-0.2.0.tar.gz"
 hash = "sha256-qkKxherzKhwbczv54ZNpJhAKU+ysf0Q4ueBkM6yLK9o="
@@ -10787,6 +12282,16 @@ license = [
 ]
 homepage = "https://github.com/htlwienwest/da-vorlage-typst"
 
+[humanistically."0.1.0"]
+url = "https://packages.typst.org/preview/humanistically-0.1.0.tar.gz"
+hash = "sha256-/Ln/CvlLIr++ZrKUE0kvcj+PgX82eg9EAk+WVAQ0hgg="
+typstDeps = []
+description = "A clean and minimal template for an academic CV in the humanities"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/breezykermo/humanistically"
+
 [humble-dtu-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/humble-dtu-thesis-0.1.0.tar.gz"
 hash = "sha256-funwyW3LwcA4eCBdoyzDQ0AbAL9px3jTLsW21XocljI="
@@ -10798,6 +12303,16 @@ license = [
     "MIT",
 ]
 
+[hy-dro-gen."0.1.2"]
+url = "https://packages.typst.org/preview/hy-dro-gen-0.1.2.tar.gz"
+hash = "sha256-Ri8wskUHxxhJ0gdbXoAz+jvEmBboPNwMWVS54N64efI="
+typstDeps = []
+description = "Word hyphenation via bindings to typst/hypher"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/hy-dro-gen"
+
 [hy-dro-gen."0.1.1"]
 url = "https://packages.typst.org/preview/hy-dro-gen-0.1.1.tar.gz"
 hash = "sha256-qm+YWpliV3QICQCwvCssTZlFBQeuqGXU+ptc8iLH2qU="
@@ -11198,6 +12713,19 @@ license = [
 ]
 homepage = "https://github.com/Nerixyz/icu-typ"
 
+[identified."0.1.0"]
+url = "https://packages.typst.org/preview/identified-0.1.0.tar.gz"
+hash = "sha256-Sw2iYXOPcpupMK03452gPQE8H7VaM2vLNHFbxK8b/9k="
+typstDeps = [
+    "fletcher_0_5_8",
+    "typsy_0_2_0",
+]
+description = "Create IDEF diagrams in seconds"
+license = [
+    "AGPL-3.0-only",
+]
+homepage = "https://codeberg.org/Andrew15-5/identified"
+
 [idwtet."0.3.0"]
 url = "https://packages.typst.org/preview/idwtet-0.3.0.tar.gz"
 hash = "sha256-EJpapwNV9RD50LXl0XBXsU8uF/NrR+uFCSBXb1lQ/10="
@@ -11228,6 +12756,22 @@ license = [
 ]
 homepage = "https://github.com/Fricsion/typst-template_ieee-style-single-column"
 
+[ijimai."1.0.0"]
+url = "https://packages.typst.org/preview/ijimai-1.0.0.tar.gz"
+hash = "sha256-hjjfA/h+YS2PVGN6cCdscCNufrnNTgmqctY/590cSuA="
+typstDeps = [
+    "datify_0_1_4",
+    "droplet_0_3_1",
+    "t4t_0_4_3",
+    "titleize_0_1_1",
+    "wrap-it_0_1_1",
+]
+description = "Template for writing articles for the International Journal of Interactive Multimedia and Artificial Intelligence (IJIMAI"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pammacdotnet/IJIMAI"
+
 [ijimai."0.0.4"]
 url = "https://packages.typst.org/preview/ijimai-0.0.4.tar.gz"
 hash = "sha256-TMGEcCP27e0mLbDZdsOBT0kpYdL+5rnbvr38Z2cjJIg="
@@ -11336,6 +12880,16 @@ license = [
 ]
 homepage = "https://codeberg.org/foxy/illc-mol-thesis"
 
+[ilm."1.4.2"]
+url = "https://packages.typst.org/preview/ilm-1.4.2.tar.gz"
+hash = "sha256-aELsI13NxkUbjqBR363Wwzd0eJ8UzP1mLsQ28+z8qbg="
+typstDeps = []
+description = "Versatile and minimal template for non-fiction writing. Ideal for class notes, reports, and books"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/talal/ilm"
+
 [ilm."1.4.1"]
 url = "https://packages.typst.org/preview/ilm-1.4.1.tar.gz"
 hash = "sha256-bNGWTEcDSqh2c/ziEEv3u92CWaFjjF6pe/2zhOv8OQg="
@@ -11702,6 +13256,41 @@ license = [
 ]
 homepage = "https://github.com/cecoeco/indic-numerals"
 
+[ineris-print."0.1.0"]
+url = "https://packages.typst.org/preview/ineris-print-0.1.0.tar.gz"
+hash = "sha256-hpWdNkHRY4jFN8hJvv0pdu/+qlnGHIb4B1UjLAgoVqo="
+typstDeps = [
+    "showybox_2_0_4",
+]
+description = "A document template using the design guidelines of French national institute for industrial environment and risks"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/frodonh/typst-packages"
+
+[ineris-slide."0.1.0"]
+url = "https://packages.typst.org/preview/ineris-slide-0.1.0.tar.gz"
+hash = "sha256-/LVt89JTIqi7KSrNZAv7bafjehuEqJmWAf92x61BlYg="
+typstDeps = [
+    "shadowed_0_2_0",
+    "showybox_2_0_4",
+    "touying_0_6_1",
+]
+description = "A presentation template using the design guidelines of the French institute for industrial environment and risks"
+license = [
+    "MIT",
+]
+
+[intextual."0.1.1"]
+url = "https://packages.typst.org/preview/intextual-0.1.1.tar.gz"
+hash = "sha256-9CP/VUh41EhH7pBOsAupE94qSV6gi6lOPJuF5iv684k="
+typstDeps = []
+description = "Flushed left/right text and individual line tagging in equations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/euwbah/intextual"
+
 [intextual."0.1.0"]
 url = "https://packages.typst.org/preview/intextual-0.1.0.tar.gz"
 hash = "sha256-AuTGRdTIY9a8ETKXLiEv+ESUJFnF9UGDco/NfPB04Hw="
@@ -11764,6 +13353,18 @@ license = [
     "MIT",
 ]
 
+[irif."0.0.1"]
+url = "https://packages.typst.org/preview/irif-0.0.1.tar.gz"
+hash = "sha256-uNuwdgAAohs+ZsvwUdSXargjcVDoV1ilc7eckRVCXEY="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+]
+description = "Numerical methods for integration, differentiation and root finding"
+license = [
+    "MIT-0",
+]
+
 [isc-hei-bthesis."0.6.0"]
 url = "https://packages.typst.org/preview/isc-hei-bthesis-0.6.0.tar.gz"
 hash = "sha256-n3e2GMZHLKtnz8WqshHjbo32eK/TW5SrQDG+Ot7qkMI="
@@ -11990,6 +13591,18 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/ISC-report"
 
+[itemize."0.2.0"]
+url = "https://packages.typst.org/preview/itemize-0.2.0.tar.gz"
+hash = "sha256-lpYFxvv5BT9M29CVn3GSDqBv3r3PAEpSR070caAcF7M="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "An easy way to customize enum and list"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tianyi-smile/itemize"
+
 [itemize."0.1.2"]
 url = "https://packages.typst.org/preview/itemize-0.1.2.tar.gz"
 hash = "sha256-odjgULdhQlhl9+mY4QATSguJ8egMxnTNcSoi1ptzzFA="
@@ -12046,6 +13659,18 @@ license = [
 ]
 homepage = "https://github.com/glpda/typst-iversymbols"
 
+[jabiz."0.1.2"]
+url = "https://packages.typst.org/preview/jabiz-0.1.2.tar.gz"
+hash = "sha256-VULtFe+MCBNIo1r2tpXwmkY08vUU2K4AfSONuIE96bg="
+typstDeps = [
+    "cjk-unbreak_0_1_1",
+]
+description = "Template for Japanese business documents. 日本語のビジネス文書テンプレート"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kimushun1101/typst-jabiz"
+
 [jabiz."0.1.1"]
 url = "https://packages.typst.org/preview/jabiz-0.1.1.tar.gz"
 hash = "sha256-0lZChZ7XzZ1WUHD5zzUYPvMi8Hgu5LbnmLG73HKNhho="
@@ -12068,6 +13693,20 @@ license = [
 ]
 homepage = "https://github.com/kimushun1101/typst-jabiz"
 
+[jaconf."0.6.0"]
+url = "https://packages.typst.org/preview/jaconf-0.6.0.tar.gz"
+hash = "sha256-O4kDiSJC4VRK0W0mrWLfpiG35tqEoGXzZKfMHrlQtGc="
+typstDeps = [
+    "cjk-unbreak_0_2_0",
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+]
+description = "Template for Japanese academic conference papers. 日本語の学会論文テンプレート"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kimushun1101/typst-jaconf"
+
 [jaconf."0.5.1"]
 url = "https://packages.typst.org/preview/jaconf-0.5.1.tar.gz"
 hash = "sha256-pTFqoSsvhXyq2zjwLwhPlQ/8pCf5bLzoEhO/49y5Zik="
@@ -12188,6 +13827,16 @@ license = [
 ]
 homepage = "https://github.com/kimushun1101/typst-jp-conf-template"
 
+[jastylest."0.1.2"]
+url = "https://packages.typst.org/preview/jastylest-0.1.2.tar.gz"
+hash = "sha256-4MIjcyWdA0pMTGNSR7UmYflpKNIMzRe6Zmrr2odF968="
+typstDeps = []
+description = "You can set up style templates for writing reports, papers, and slides in Japanese. It works similarly to LaTeX"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/raygo0312/jastylest.git"
+
 [jastylest."0.1.1"]
 url = "https://packages.typst.org/preview/jastylest-0.1.1.tar.gz"
 hash = "sha256-3b3jtsw3E6EIbsVyB7RE0dBibdjp1P6PHSYN+OAJyww="
@@ -12306,6 +13955,20 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/jogs"
 
+[jotter-polylux."0.1.0"]
+url = "https://packages.typst.org/preview/jotter-polylux-0.1.0.tar.gz"
+hash = "sha256-j7u4NOvCwMnMp1Vu2N3JqzV0bf7iRTXRZ9xinB2Rhyg="
+typstDeps = [
+    "polylux_0_4_0",
+    "suiji_0_4_0",
+    "umbra_0_1_1",
+]
+description = "Handwritten notebook style template for Polylux"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/polylux-typ/jotter"
+
 [js."0.1.3"]
 url = "https://packages.typst.org/preview/js-0.1.3.tar.gz"
 hash = "sha256-yf7bg3vx2h8KY/VSqL6lJhbiN0Vk0s/BHt7OIpIAUMw="
@@ -12356,6 +14019,15 @@ license = [
 ]
 homepage = "https://github.com/qjebbs/typst-jsonpath"
 
+[jsonschemeyst."0.0.1"]
+url = "https://packages.typst.org/preview/jsonschemeyst-0.0.1.tar.gz"
+hash = "sha256-9AEzhMw6JgUhBozhbbrZyyzXtDu9h/4hTEeUq7WFyg8="
+typstDeps = []
+description = "jsonschema validator for typst"
+license = [
+    "MIT",
+]
+
 [jumble."0.0.1"]
 url = "https://packages.typst.org/preview/jumble-0.0.1.tar.gz"
 hash = "sha256-GnQdiXXCTIIILynOiWgbwmmovZ+6x99IjkiGzOnzVVA="
@@ -12395,6 +14067,16 @@ license = [
     "MIT",
 ]
 
+[k-mapper."1.3.0"]
+url = "https://packages.typst.org/preview/k-mapper-1.3.0.tar.gz"
+hash = "sha256-d9/pdDMbCIiJxveqqHxpe9PRdzZzJ4RNLRvIds98WUM="
+typstDeps = []
+description = "A package to add Karnaugh maps into Typst projects"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/derekchai/typst-karnaugh-map"
+
 [k-mapper."1.2.0"]
 url = "https://packages.typst.org/preview/k-mapper-1.2.0.tar.gz"
 hash = "sha256-iJj/FMGu/4DAz6yqrUZ62WeFxhXVxszkVyqeS0NOnDg="
@@ -12435,6 +14117,16 @@ license = [
 ]
 homepage = "https://github.com/istudyatuni/kanjimo"
 
+[kantan."0.1.0"]
+url = "https://packages.typst.org/preview/kantan-0.1.0.tar.gz"
+hash = "sha256-8xZmVXT+LP34XM7TFBE6NFyvWjpjhWVuP1/8lEI72jc="
+typstDeps = []
+description = "Easily create kanban boards with Typst"
+license = [
+    "AGPL-3.0-only",
+]
+homepage = "https://codeberg.org/Andrew15-5/kantan"
+
 [kdl-unofficial-template."0.1.0"]
 url = "https://packages.typst.org/preview/kdl-unofficial-template-0.1.0.tar.gz"
 hash = "sha256-GDTzRTc+9O/8QJ50qZZZlXUxhVYPzq2NRym6yKZ/3v4="
@@ -12448,6 +14140,30 @@ license = [
     "MIT",
 ]
 
+[kebab-chart."0.2.0"]
+url = "https://packages.typst.org/preview/kebab-chart-0.2.0.tar.gz"
+hash = "sha256-kQXGnNXEoyIOnhJ/fpvTO31opTzcowzBunOd3dN+h/g="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Chart for temporal span representation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tguichaoua/kebab-chart"
+
+[kebab-chart."0.1.0"]
+url = "https://packages.typst.org/preview/kebab-chart-0.1.0.tar.gz"
+hash = "sha256-iIYiLe8b0yDnCeLIy5RETL/13B61u2itNI1jds6wn9s="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Chart for temporal span representation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tguichaoua/kebab-chart"
+
 [keyle."0.2.0"]
 url = "https://packages.typst.org/preview/keyle-0.2.0.tar.gz"
 hash = "sha256-RhC88JBzKG1muu+hoWB/Y8Q6/KUyeU72EU0OzllpUBA="
@@ -12596,6 +14312,16 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/komet"
 
+[koty."0.1.0"]
+url = "https://packages.typst.org/preview/koty-0.1.0.tar.gz"
+hash = "sha256-J72L3OefBIEeLY7xiKGKGyweXSPEUohnbNjNEz6NvGY="
+typstDeps = []
+description = "Choose correct josa(particle) for a Korean word & format numbers in Korean"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/shlewislee/koty"
+
 [kouhu."0.2.0"]
 url = "https://packages.typst.org/preview/kouhu-0.2.0.tar.gz"
 hash = "sha256-Q5qLfexfuH7oRNDiyff1/moFN7QplvzkPYdxpjgkR1A="
@@ -12770,6 +14496,18 @@ license = [
 ]
 homepage = "https://github.com/luca-schlecker/typst-lambdabus"
 
+[larrow."1.0.0"]
+url = "https://packages.typst.org/preview/larrow-1.0.0.tar.gz"
+hash = "sha256-mzfcZVzldR9+gvq+An1j/Fc1Oh26NqGcU96TbIXxtXs="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Draw and style arrows between labels"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/larrow"
+
 [lasagna."0.1.0"]
 url = "https://packages.typst.org/preview/lasagna-0.1.0.tar.gz"
 hash = "sha256-5wp2UXpeMAJepsYriZ8i2gSaIBtiSGpfkGVlTVzTkBc="
@@ -13155,6 +14893,18 @@ license = [
 ]
 homepage = "https://github.com/mentonin/libra"
 
+[light-cv."0.2.1"]
+url = "https://packages.typst.org/preview/light-cv-0.2.1.tar.gz"
+hash = "sha256-WmcGyk2WzzCBK60V7BR04pO2i1ADQC/fw0aUFefBBw0="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "Minimalistic CV template for your own CV. Please install the font awesome fonts on your system before using the template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AnsgarLichter/cv-typst-template"
+
 [light-cv."0.2.0"]
 url = "https://packages.typst.org/preview/light-cv-0.2.0.tar.gz"
 hash = "sha256-GYYEH6YzC+yWoItv6om5HruDMqe1DbhiCYQ65bV6VDc="
@@ -13283,6 +15033,19 @@ license = [
 ]
 homepage = "https://github.com/ellsphillips/lineal"
 
+[lingotree."1.0.0"]
+url = "https://packages.typst.org/preview/lingotree-1.0.0.tar.gz"
+hash = "sha256-4y7QptYL3dM4Za4/Iv35X1Ofavyf0QC211a8gRaMHUU="
+typstDeps = [
+    "cetz_0_4_2",
+    "mannot_0_3_0",
+]
+description = "Draws linguistic syntactic trees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KenyC/typst-lingotree"
+
 [linguify."0.4.2"]
 url = "https://packages.typst.org/preview/linguify-0.4.2.tar.gz"
 hash = "sha256-ZwDpQZT19wqo2nrhIHaMHZPTyHam3/BhMlsYuPLR8a0="
@@ -13353,6 +15116,26 @@ license = [
 ]
 homepage = "https://github.com/jomaway/typst-linguify"
 
+[linked-cv."0.1.0"]
+url = "https://packages.typst.org/preview/linked-cv-0.1.0.tar.gz"
+hash = "sha256-pvxseyfopEF0zPQFFjQ+/SIpB8ys90BMz2rX6i6eQIs="
+typstDeps = []
+description = "A beautiful CV template that emulates the LinkedIn UI"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ellsphillips/linked-cv"
+
+[linked-cv."0.0.1"]
+url = "https://packages.typst.org/preview/linked-cv-0.0.1.tar.gz"
+hash = "sha256-vNsifVzF7EocdAWM4eFrjGVVd62IMM8mwWuVCpYoSd0="
+typstDeps = []
+description = "A beautiful CV template that emulates the LinkedIn UI"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ellsphillips/linked-cv"
+
 [linkify."0.1.1"]
 url = "https://packages.typst.org/preview/linkify-0.1.1.tar.gz"
 hash = "sha256-UZ9ewiKMMs0hT3vR4NQ4SMJPlQzRwZ42iyHZDDradtU="
@@ -13410,6 +15193,15 @@ license = [
 ]
 homepage = "https://github.com/thatfloflo/typst-linphon"
 
+[litfass."0.1.1"]
+url = "https://packages.typst.org/preview/litfass-0.1.1.tar.gz"
+hash = "sha256-o91DUjBvdQXbwhtbEAlGXcPMifaUTPcT/DVsuu2rHNo="
+typstDeps = []
+description = "A typst package to design content like posters based on a tiling layout"
+license = [
+    "MIT",
+]
+
 [litfass."0.1.0"]
 url = "https://packages.typst.org/preview/litfass-0.1.0.tar.gz"
 hash = "sha256-Tzul9IqpXlDeMJ/z5WY+KOnu3hx1Nej+m2vRXZK952Y="
@@ -13449,10 +15241,20 @@ license = [
 ]
 homepage = "https://github.com/andreasKroepelin/lovelace"
 
-[lucky-icml."0.7.0"]
-url = "https://packages.typst.org/preview/lucky-icml-0.7.0.tar.gz"
-hash = "sha256-r9+WcDaDrRc1RozrwLFWbh8m7W0lXSn7Bsh2K0RM2FI="
-typstDeps = [
+[lucide."0.1.0"]
+url = "https://packages.typst.org/preview/lucide-0.1.0.tar.gz"
+hash = "sha256-Fs1wvkkDr6iYZrwOFcJI+J/vEv05SqM8e5YgdGqPez8="
+typstDeps = []
+description = "A Typst library for Lucide icons"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lieunoir/typst-lucide"
+
+[lucky-icml."0.7.0"]
+url = "https://packages.typst.org/preview/lucky-icml-0.7.0.tar.gz"
+hash = "sha256-r9+WcDaDrRc1RozrwLFWbh8m7W0lXSn7Bsh2K0RM2FI="
+typstDeps = [
     "algorithmic_0_1_0",
     "lemmify_0_1_7",
 ]
@@ -13515,6 +15317,16 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/typst-lure"
 
+[luzid-checkbox."0.1.0"]
+url = "https://packages.typst.org/preview/luzid-checkbox-0.1.0.tar.gz"
+hash = "sha256-URcEcKfVf7js9Hp2JztKXb7cIWZ/8rZst7B4Re6wwj8="
+typstDeps = []
+description = "Write checklists in a markdown syntax and use icons like many Obsidian themes"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/z1glr/luzid-checkbox"
+
 [lyceum."0.1.0"]
 url = "https://packages.typst.org/preview/lyceum-0.1.0.tar.gz"
 hash = "sha256-R9YJpG9Qh3Wfrad9kSZKLOJXMScffGX7adVigIb0mKs="
@@ -13606,6 +15418,21 @@ license = [
 ]
 homepage = "https://github.com/NanamiNakano/typst-mahou-cv"
 
+[mannot."0.3.1"]
+url = "https://packages.typst.org/preview/mannot-0.3.1.tar.gz"
+hash = "sha256-s1lGFHMpauJBO9OsHTHg5XtFqLZLTZOJjs6X6ANN/Nw="
+typstDeps = [
+    "cetz_0_4_2",
+    "codly_1_3_0",
+    "tidy_0_4_3",
+    "tiptoe_0_3_2",
+]
+description = "A package for marking and annotating in math blocks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ryuryu-ymj/mannot"
+
 [mannot."0.3.0"]
 url = "https://packages.typst.org/preview/mannot-0.3.0.tar.gz"
 hash = "sha256-akdMPerbH8WpVQ1OACR9HOceZunKGTkj6jfh7s6ChFA="
@@ -13821,6 +15648,26 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-marge"
 
+[marginalia."0.3.0"]
+url = "https://packages.typst.org/preview/marginalia-0.3.0.tar.gz"
+hash = "sha256-GkXbKa+z+8AULWM6SujWvuOBhPvvwNvWN7c5oSY2evw="
+typstDeps = []
+description = "Configurable margin-notes with smart positioning and matching wide-blocks"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nleanba/typst-marginalia"
+
+[marginalia."0.2.4"]
+url = "https://packages.typst.org/preview/marginalia-0.2.4.tar.gz"
+hash = "sha256-FGuVvz8Jhe9zXZ9x6kGxTOpjTFGPZYlBLRytng2MW4Y="
+typstDeps = []
+description = "Configurable margin-notes with smart positioning and matching wide-blocks"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nleanba/typst-marginalia"
+
 [marginalia."0.2.3"]
 url = "https://packages.typst.org/preview/marginalia-0.2.3.tar.gz"
 hash = "sha256-MlRBH+5enH8cb+E2+8X0X4I9wuB8mgbH0k5SONdUN08="
@@ -13955,6 +15802,20 @@ license = [
 ]
 homepage = "https://github.com/AcqRel/matador"
 
+[matofletcher."0.1.1"]
+url = "https://packages.typst.org/preview/matofletcher-0.1.1.tar.gz"
+hash = "sha256-UUeM/e0eqinqVUiE5zgq+8RdzJSFW++POAAiun6yIXE="
+typstDeps = [
+    "fletcher_0_5_8",
+    "tidy_0_4_3",
+    "titleize_0_1_1",
+]
+description = "Easier diagrams with fletcher (fork of autofletcher"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/Andrew15-5/matofletcher"
+
 [matset."0.1.0"]
 url = "https://packages.typst.org/preview/matset-0.1.0.tar.gz"
 hash = "sha256-PXzwRXLAH98V2L6TR/Y+9UZRgXxs4vKgXm1ciYZ7UCM="
@@ -14030,6 +15891,36 @@ license = [
 ]
 homepage = "https://github.com/sxdl/MCM-Typst-template"
 
+[meander."0.2.5"]
+url = "https://packages.typst.org/preview/meander-0.2.5.tar.gz"
+hash = "sha256-wVC4hYo5znCHfk6sBnZU7PLA+SAyNHgwTBXgIA6Te1M="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
+[meander."0.2.4"]
+url = "https://packages.typst.org/preview/meander-0.2.4.tar.gz"
+hash = "sha256-TQch87tEUVVT9uwAmh2K3FmOwDge0WSQrQVBPFwIg8A="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
+[meander."0.2.3"]
+url = "https://packages.typst.org/preview/meander-0.2.3.tar.gz"
+hash = "sha256-gq6DAurRsDW5G0rpXA306rLkQ76EisaW2/GuaBotQmU="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
 [meander."0.2.2"]
 url = "https://packages.typst.org/preview/meander-0.2.2.tar.gz"
 hash = "sha256-IPJ9tcI5jF3WO6a8XKAUquipvmlAuob/GxkxzIoN0D8="
@@ -14082,6 +15973,28 @@ license = [
 ]
 homepage = "https://github.com/34j/typst-cetz-mechanical-system"
 
+[melt."0.1.0"]
+url = "https://packages.typst.org/preview/melt-0.1.0.tar.gz"
+hash = "sha256-QSqvdHnu/hnUOY6R7Drru7UuT65xkVusjKJ+24VbE6g="
+typstDeps = []
+description = "Introspect fonts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/RungeCC/melt"
+
+[mephistypsteles."0.4.0"]
+url = "https://packages.typst.org/preview/mephistypsteles-0.4.0.tar.gz"
+hash = "sha256-c2JP3m/i7snfC5RO1p9uKzI0UYPCsR4G36hHVS2+PTg="
+typstDeps = [
+    "cetz_0_1_0",
+]
+description = "The devil's reflection, using typst in typst"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/T0mstone/mephistypsteles"
+
 [mephistypsteles."0.3.0"]
 url = "https://packages.typst.org/preview/mephistypsteles-0.3.0.tar.gz"
 hash = "sha256-/XWM4SMGT+ZUAEb0QCNxNp8JkHqGInjwY3/zXWrQkls="
@@ -14352,6 +16265,16 @@ license = [
 ]
 homepage = "https://github.com/mayconfmelo/min-article"
 
+[min-book."1.3.0"]
+url = "https://packages.typst.org/preview/min-book-1.3.0.tar.gz"
+hash = "sha256-smVBNUl/pGgFVaxVJFJCDDCpkgJ/oQuswjWMLjQ/GM0="
+typstDeps = []
+description = "Simple and complete books without introducing new syntax"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayconfmelo/min-book"
+
 [min-book."1.2.1"]
 url = "https://packages.typst.org/preview/min-book-1.2.1.tar.gz"
 hash = "sha256-5iCwJwBZmSfo6MbdHfnKd+lUrjyPWtzzBq8J+Sklcto="
@@ -14818,6 +16741,18 @@ license = [
 ]
 homepage = "https://gitlab.com/human_person/typst-local-outline"
 
+[mino."0.1.3"]
+url = "https://packages.typst.org/preview/mino-0.1.3.tar.gz"
+hash = "sha256-PTCaNxInFPFj0qGXzXlrslPxgZ5RgYFHSsryWWAJyYY="
+typstDeps = [
+    "jogs_0_2_4",
+]
+description = "Render tetris fumen in typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Enter-tainer/mino"
+
 [mino."0.1.2"]
 url = "https://packages.typst.org/preview/mino-0.1.2.tar.gz"
 hash = "sha256-6RODyq64Bvkl7AXQju2pL4A3Nq/NbO8VfZs9szuJJtM="
@@ -14854,6 +16789,16 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/mino"
 
+[mitex."0.2.6"]
+url = "https://packages.typst.org/preview/mitex-0.2.6.tar.gz"
+hash = "sha256-u9wWAsK76NjJTDDxNtlp+vucB9Yiop0Sw2+kJyejRZM="
+typstDeps = []
+description = "LaTeX support for Typst, powered by Rust and WASM"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/mitex-rs/mitex"
+
 [mitex."0.2.5"]
 url = "https://packages.typst.org/preview/mitex-0.2.5.tar.gz"
 hash = "sha256-kvVQT22lWFLxlfXwWC9wWgZXVJMJEf63Uuzri0/NnqY="
@@ -15054,6 +16999,20 @@ license = [
 ]
 homepage = "https://github.com/mosrat/modern-bnu-thesis"
 
+[modern-buaa-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-buaa-thesis-0.1.1.tar.gz"
+hash = "sha256-y4X7IWYd4+SW+DQG7GmNT/T5cEvwp6JRxXcsKn1/ot4="
+typstDeps = [
+    "cuti_0_3_0",
+    "lovelace_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A modern thesis template for BUAA"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wangjq4214/buaa-thesis"
+
 [modern-buaa-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-buaa-thesis-0.1.0.tar.gz"
 hash = "sha256-++OOFppMGyurhhbXBMtrIKVofN+ldhqcdYH3m+8g0aA="
@@ -15088,6 +17047,24 @@ license = [
 ]
 homepage = "https://github.com/aFei-CQUT/modern-cqut-thesis"
 
+[modern-cug-report."0.1.3"]
+url = "https://packages.typst.org/preview/modern-cug-report-0.1.3.tar.gz"
+hash = "sha256-ZTkd+ujt4R24DS+w0wWZl+Y9g6DkGwyg4SNKYjG3o90="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_3_0",
+    "mannot_0_3_1",
+    "mitex_0_2_6",
+    "physica_0_9_7",
+    "showybox_2_0_4",
+]
+description = "Chinese Technical report writing standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CUG-hydro/modern-cug-report.typ"
+
 [modern-cug-report."0.1.1"]
 url = "https://packages.typst.org/preview/modern-cug-report-0.1.1.tar.gz"
 hash = "sha256-tDNx5sL+we4WNxEFa+oHMNfe9nvbB717gKz87Jjobmk="
@@ -15423,6 +17400,35 @@ license = [
 ]
 homepage = "https://github.com/jtchen2k/modern-ecnu-thesis"
 
+[modern-fzu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-fzu-thesis-0.1.0.tar.gz"
+hash = "sha256-P0EY6Li2lbZJljzkKZXi+icfqPmq49jdVCcBv+x8nGQ="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_1_0",
+    "i-figured_0_2_4",
+    "lovelace_0_3_0",
+    "numbly_0_1_0",
+    "pinit_0_2_2",
+    "tablex_0_0_9",
+    "zebraw_0_5_4",
+]
+description = "福州大学学位论文模板。Modern Fuzhou University Thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zenor0/modern-fzu-thesis"
+
+[modern-g7-32."0.2.0"]
+url = "https://packages.typst.org/preview/modern-g7-32-0.2.0.tar.gz"
+hash = "sha256-4XhQ3/+/kPDXumxdtFFE6dxkhk8V5zIZaJ+NQlya71k="
+typstDeps = []
+description = "Template for academic documents in compliance with GOST 7.32‑2017"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/typst-g7-32/modern-g7-32"
+
 [modern-g7-32."0.1.0"]
 url = "https://packages.typst.org/preview/modern-g7-32-0.1.0.tar.gz"
 hash = "sha256-eueqW82lVMD0Ii45pLAlD4Rw7NuF9mdfuTWXgQ1Oylw="
@@ -15435,6 +17441,35 @@ license = [
 ]
 homepage = "https://github.com/typst-g7-32/modern-g7-32"
 
+[modern-hfut-report."0.1.0"]
+url = "https://packages.typst.org/preview/modern-hfut-report-0.1.0.tar.gz"
+hash = "sha256-N+hNyWfSzxYDFUaB4qPiZUsoO6nt3YtS62slggHJnLU="
+typstDeps = [
+    "i-figured_0_2_4",
+    "zh-format_0_1_0",
+]
+description = "合肥工业大学课程现代设计报告模板。Modern report template for HFUT"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KercyDing/modern-hfut-report"
+
+[modern-hkust-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-hkust-thesis-0.1.0.tar.gz"
+hash = "sha256-sBNXAJYFrm88NhvxpTKrHXIGGDqa6dPJRry45CKLAO0="
+typstDeps = [
+    "abbr_0_2_3",
+    "booktabs_0_0_4",
+    "datify-core_1_0_0",
+    "numbly_0_1_0",
+    "titleize_0_1_1",
+]
+description = "📄 Thesis Template for HKUST-GZ in typst"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.hkust-gz.edu.cn/jlu625/typst-thesis-template"
+
 [modern-hsh-thesis."1.1.1"]
 url = "https://packages.typst.org/preview/modern-hsh-thesis-1.1.1.tar.gz"
 hash = "sha256-X7gt1MdV8F+vArCrPDwMfLlA3ZndNgo0tOXJo7OV/8M="
@@ -15525,6 +17560,48 @@ license = [
 ]
 homepage = "https://github.com/MrToWy/hsh-thesis"
 
+[modern-hust-cse-report."0.1.0"]
+url = "https://packages.typst.org/preview/modern-hust-cse-report-0.1.0.tar.gz"
+hash = "sha256-xp03V7PC+OnC/NnQUm5A4awBjg9W2XXRwgyZUqYzaYY="
+typstDeps = [
+    "cuti_0_3_0",
+]
+description = "An unofficial lab report template for the School of Cyber Science and Engineering at HUST"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/DzmingLi/hust-cse-report"
+
+[modern-innopolis-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-innopolis-thesis-0.1.0.tar.gz"
+hash = "sha256-72F1Bhh3iIGFm3XwtcB2TCHSbjus5nSoO4ICCP+QIpk="
+typstDeps = []
+description = "Thesis template for Innopolis University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sh3b0/innopolis-thesis"
+
+[modern-iu-thesis."0.1.4"]
+url = "https://packages.typst.org/preview/modern-iu-thesis-0.1.4.tar.gz"
+hash = "sha256-/zONmk7558Gi4HzZAtVlQ0fzWVe5sDEqnHwq1TEnOgE="
+typstDeps = []
+description = "Modern Typst thesis template for Indiana University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bojohnson5/modern-iu-thesis"
+
+[modern-iu-thesis."0.1.3"]
+url = "https://packages.typst.org/preview/modern-iu-thesis-0.1.3.tar.gz"
+hash = "sha256-tdGlp+bW/S7MAc7bi7lkXwbx48y7UVCWtviiRlkeTVI="
+typstDeps = []
+description = "Modern Typst thesis template for Indiana University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bojohnson5/modern-iu-thesis"
+
 [modern-iu-thesis."0.1.2"]
 url = "https://packages.typst.org/preview/modern-iu-thesis-0.1.2.tar.gz"
 hash = "sha256-D7f+z1GZAomGWR+DhcwXEC0vkj03GpCMmQoWuCdq6Cc="
@@ -15555,6 +17632,41 @@ license = [
 ]
 homepage = "https://github.com/bojohnson5/modern-iu-thesis"
 
+[modern-mla."0.1.0"]
+url = "https://packages.typst.org/preview/modern-mla-0.1.0.tar.gz"
+hash = "sha256-JGsMcYkoS8P5D/n94WPCE1vCQIhGOHbu4adZ5T0UYQ4="
+typstDeps = []
+description = "Template for MLA formats"
+license = [
+    "MIT",
+]
+homepage = "https://nest.pijul.com/DzmingLi/typst-mla-template"
+
+[modern-nenu-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-nenu-thesis-0.1.1.tar.gz"
+hash = "sha256-Kl4vjpIcZ+Umx2nqqhiYZpJuoySKTrfCffiKeQESG7g="
+typstDeps = [
+    "cetz_0_4_2",
+    "cheq_0_3_0",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "cuti_0_3_0",
+    "gentle-clues_1_2_0",
+    "i-figured_0_2_4",
+    "kouhu_0_2_0",
+    "lovelace_0_3_0",
+    "modern-nenu-thesis_0_1_0",
+    "numbly_0_1_0",
+    "shiroa_0_2_3",
+    "tablex_0_0_9",
+    "tidy_0_4_3",
+]
+description = "A thesis template for NENU students"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/virgiling/NENU-Thesis-Typst"
+
 [modern-nenu-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-nenu-thesis-0.1.0.tar.gz"
 hash = "sha256-VTZxh33UXcUDsglbmskbTJNEeM21tga942QtJwYQf9U="
@@ -15683,6 +17795,19 @@ license = [
 ]
 homepage = "https://github.com/nju-lug/modern-nju-thesis"
 
+[modern-ovgu-fma-polylux."1.0.0"]
+url = "https://packages.typst.org/preview/modern-ovgu-fma-polylux-1.0.0.tar.gz"
+hash = "sha256-fUXLgeIVGYWXFntGeblVh3TuUw10qZ7Sa3DsG25e9rw="
+typstDeps = [
+    "ez-today_0_3_0",
+    "polylux_0_4_0",
+]
+description = "Unofficial template for creating presentations with Polylux in the style of the Faculty of Mathematics at the Otto-von-Guericke-University Magdeburg"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tibirius24/modern-ovgu-fma-polylux"
+
 [modern-ovgu-fma-polylux."0.2.0"]
 url = "https://packages.typst.org/preview/modern-ovgu-fma-polylux-0.2.0.tar.gz"
 hash = "sha256-AE77lJp+tAOPHWV2eN+nRgpCA8wm4rEBJJ4a0mb79hA="
@@ -15737,6 +17862,16 @@ license = [
 ]
 homepage = "https://github.com/UM-nerds/modern-report-umfds"
 
+[modern-resume."1.0.0"]
+url = "https://packages.typst.org/preview/modern-resume-1.0.0.tar.gz"
+hash = "sha256-g7ADBDzyhPwPXYFuCwlxdBojaqpaCk6bdxbe3mZL6gU="
+typstDeps = []
+description = "A modern resume/CV template"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/peterpf/modern-typst-resume"
+
 [modern-resume."0.1.0"]
 url = "https://packages.typst.org/preview/modern-resume-0.1.0.tar.gz"
 hash = "sha256-J7ACHS7XS/vTX5CBZW/Z+W2y87m+MR39StgBQu/A/wE="
@@ -15762,6 +17897,18 @@ license = [
 ]
 homepage = "https://github.com/SergeyGorchakov/russian-phd-thesis-template-typst"
 
+[modern-se-kul-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-se-kul-thesis-0.1.0.tar.gz"
+hash = "sha256-5mVvT7tdhp1w46FZuvxLRK5G09eVfk1zbXTXlBTXLEY="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Unofficial Master's thesis template for writing a thesis at the engineering science faculty at KU Leuven"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/benjamineeckh/kul-typst-template"
+
 [modern-shu-thesis."0.3.3"]
 url = "https://packages.typst.org/preview/modern-shu-thesis-0.3.3.tar.gz"
 hash = "sha256-DgolzfJo0xU5W9dofKZt2wjOJJgke8CsIsa0/74Iv/s="
@@ -15865,6 +18012,31 @@ license = [
 ]
 homepage = "https://github.com/XY-cpp/typst-shu-thesis"
 
+[modern-sjtu-thesis."0.5.1"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.5.1.tar.gz"
+hash = "sha256-smLLOXtmnMx8eiG/6dv/eoPF4KLK1vYv4DgFJYquXaQ="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_3_0",
+    "equate_0_3_2",
+    "fletcher_0_5_8",
+    "i-figured_0_2_4",
+    "itemize_0_2_0",
+    "lilaq_0_5_0",
+    "lovelace_0_3_0",
+    "numbly_0_1_0",
+    "suiji_0_4_0",
+    "theorion_0_4_1",
+    "unify_0_7_1",
+    "wordometer_0_1_5",
+]
+description = "上海交通大学学位论文 Typst 模板。Shanghai Jiao Tong University Thesis Typst Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tzhtaylor/modern-sjtu-thesis"
+
 [modern-sjtu-thesis."0.5.0"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.5.0.tar.gz"
 hash = "sha256-mT20e+5dQeK6uq/kkVOp/VV69cPOBFcKxgqkCyzTTuE="
@@ -16381,10 +18553,58 @@ license = [
 ]
 homepage = "https://github.com/mrtz-j/typst-thesis-template"
 
-[modern-unimib-thesis."0.1.1"]
-url = "https://packages.typst.org/preview/modern-unimib-thesis-0.1.1.tar.gz"
-hash = "sha256-JhW++7nk8wbg5Zvtr49OCH93p4y0aJCkEIQSPwtK+Mk="
-typstDeps = []
+[modern-um-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-um-thesis-0.1.1.tar.gz"
+hash = "sha256-iOgh+EBDI8wlhfOElXwWwgmVeaNLtp3P8TyR36E3fkI="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "cuti_0_3_0",
+    "fletcher_0_5_8",
+    "hallon_0_1_3",
+    "i-figured_0_2_4",
+    "itemize_0_1_2",
+    "numbly_0_1_0",
+    "theorion_0_4_1",
+    "unify_0_7_1",
+    "wordometer_0_1_5",
+]
+description = "Thesis for University of Macau. 澳门大学学位论文。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ShabbyGayBar/modern-um-thesis"
+
+[modern-um-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-um-thesis-0.1.0.tar.gz"
+hash = "sha256-kE/l8FCGLJLphvokMsAPAOBjpC5VnhVZaSCAyyEVCxw="
+typstDeps = [
+    "cetz_0_4_1",
+    "cetz-plot_0_1_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "cuti_0_3_0",
+    "fletcher_0_5_8",
+    "hallon_0_1_2",
+    "i-figured_0_2_4",
+    "itemize_0_1_2",
+    "numbly_0_1_0",
+    "theorion_0_4_0",
+    "unify_0_7_1",
+    "wordometer_0_1_5",
+]
+description = "Thesis for University of Macau. 澳门大学学位论文。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ShabbyGayBar/modern-um-thesis"
+
+[modern-unimib-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-unimib-thesis-0.1.1.tar.gz"
+hash = "sha256-JhW++7nk8wbg5Zvtr49OCH93p4y0aJCkEIQSPwtK+Mk="
+typstDeps = []
 description = "A thesis template of the University of Milano-Bicocca"
 license = [
     "MIT",
@@ -16535,6 +18755,16 @@ license = [
 ]
 homepage = "https://github.com/alex289/whs-typst-templates"
 
+[modern-wku-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/modern-wku-thesis-0.1.2.tar.gz"
+hash = "sha256-aPA8fg7i/54tDdKPe+e9Qmin8z9xjit/y+B8ar/hjyU="
+typstDeps = []
+description = "A Typst template for graduate thesis at Wenzhou-Kean University Computer Science and Mathematics department"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Timmycheng/wku-thesis"
+
 [modern-wku-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-wku-thesis-0.1.0.tar.gz"
 hash = "sha256-tD2YKtR2PC68wKqtPrH7J2nI0uKsHiNadcRd51cUrmk="
@@ -16610,6 +18840,18 @@ license = [
 ]
 homepage = "https://github.com/Woodman3/modern-ysu-thesis"
 
+[moderner-cv."0.2.1"]
+url = "https://packages.typst.org/preview/moderner-cv-0.2.1.tar.gz"
+hash = "sha256-znF0GdFXh7MjSW0VQHhl7+rduQHTigKEAkdRe2NV/80="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "A resume template based on the moderncv LaTeX package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pavelzw/moderner-cv"
+
 [moderner-cv."0.2.0"]
 url = "https://packages.typst.org/preview/moderner-cv-0.2.0.tar.gz"
 hash = "sha256-SLpINhWjyxPfvH5RxvHll1+kg6IDXcCI1SY7AmLxCwA="
@@ -16658,6 +18900,18 @@ license = [
 ]
 homepage = "https://github.com/pavelzw/moderner-cv"
 
+[modernpro-coverletter."0.0.7"]
+url = "https://packages.typst.org/preview/modernpro-coverletter-0.0.7.tar.gz"
+hash = "sha256-vnwdrdqqHvOsRuowpSRRz9ISLTb0g2LIhpwikwWmr5E="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "A cover letter template with modern Sans font for job applications and other formal letters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jxpeng98/typst-coverletter"
+
 [modernpro-coverletter."0.0.6"]
 url = "https://packages.typst.org/preview/modernpro-coverletter-0.0.6.tar.gz"
 hash = "sha256-l0qPsfMNR13q9biyNNT52QpcysAzBaFMI5Ajj2wkUoo="
@@ -16726,6 +18980,30 @@ license = [
 ]
 homepage = "https://github.com/jxpeng98/typst-coverletter"
 
+[modernpro-cv."1.3.0"]
+url = "https://packages.typst.org/preview/modernpro-cv-1.3.0.tar.gz"
+hash = "sha256-fgBsthfHyAxPRn2NeSl6vsbQMKCxr+ELa7Fcct7qcFo="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "A CV template inspired by Deedy-Resume"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jxpeng98/Typst-CV-Resume"
+
+[modernpro-cv."1.2.1"]
+url = "https://packages.typst.org/preview/modernpro-cv-1.2.1.tar.gz"
+hash = "sha256-g+xop9vVcdtt3tC7gndO58Fo736rs2kXewsYsCr2F34="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "A CV template inspired by Deedy-Resume"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jxpeng98/Typst-CV-Resume"
+
 [modernpro-cv."1.1.0"]
 url = "https://packages.typst.org/preview/modernpro-cv-1.1.0.tar.gz"
 hash = "sha256-PUOQdjENPiO7uCKzPhvgk5BV5RtlCwKl+VYvZOehDEA="
@@ -16794,6 +19072,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-moodular"
 
+[muchpdf."0.1.2"]
+url = "https://packages.typst.org/preview/muchpdf-0.1.2.tar.gz"
+hash = "sha256-5cOmp2fjbC21WgIlLhzI+ruldourhMHoDXjQ8pNgCoc="
+typstDeps = []
+description = "Include PDF images in your Typst document"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/frozolotl/muchpdf"
+
 [muchpdf."0.1.1"]
 url = "https://packages.typst.org/preview/muchpdf-0.1.1.tar.gz"
 hash = "sha256-E1ixacLZmArz2m9vPXEQDnvzqon2lsfyztMUOVxeNks="
@@ -16814,6 +19102,18 @@ license = [
 ]
 homepage = "https://github.com/frozolotl/muchpdf"
 
+[muw-community-templates."0.1.2"]
+url = "https://packages.typst.org/preview/muw-community-templates-0.1.2.tar.gz"
+hash = "sha256-GXzJq4ZXr4EZ66SOuLmFoImckiLMxHrfWIbB6aZMNW4="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "Library of templates in 'Medical University of Vienna' CD"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/felixbd/muw-templates"
+
 [muw-community-templates."0.1.1"]
 url = "https://packages.typst.org/preview/muw-community-templates-0.1.1.tar.gz"
 hash = "sha256-cXOeiTlWHM7h4IGm/2SXT0wKYnVjfLW0rqdAgFYAqpg="
@@ -16949,6 +19249,44 @@ license = [
 ]
 homepage = "https://github.com/Haouo/NCKU-Thesis-Typst"
 
+[neat-cv."0.6.0"]
+url = "https://packages.typst.org/preview/neat-cv-0.6.0.tar.gz"
+hash = "sha256-K+i5yfQ4deSKjxlO+O0u6z5/SIBC60qQFYN7lw7y3TE="
+typstDeps = [
+    "datify_1_0_0",
+    "fontawesome_0_6_0",
+]
+description = "A modern and elegant CV template for Typst, inspired by Awesome CV and simple-hisptercv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dialvarezs/neat-cv"
+
+[neat-cv."0.5.1"]
+url = "https://packages.typst.org/preview/neat-cv-0.5.1.tar.gz"
+hash = "sha256-R6F9L61FIJxFSJxRUBTUJklIyMYXANFFdKr60oQcWGg="
+typstDeps = [
+    "datify_1_0_0",
+    "fontawesome_0_6_0",
+]
+description = "A modern and elegant CV template for Typst, inspired by Awesome CV and simple-hisptercv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dialvarezs/neat-cv"
+
+[neat-cv."0.5.0"]
+url = "https://packages.typst.org/preview/neat-cv-0.5.0.tar.gz"
+hash = "sha256-cAonrcjWNDOKnFq1vmApwvcyy+ZMbETCzMH6N/b0aM8="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "A modern and elegant CV template for Typst, inspired by Awesome CV and simple-hisptercv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dialvarezs/neat-cv"
+
 [neat-cv."0.4.0"]
 url = "https://packages.typst.org/preview/neat-cv-0.4.0.tar.gz"
 hash = "sha256-ffJa8JESI8+gr1QMcvSm+VmHea5HI0AANDlIFTjUjvA="
@@ -17031,6 +19369,16 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/neat-timetable"
 
+[neoplot."0.0.4"]
+url = "https://packages.typst.org/preview/neoplot-0.0.4.tar.gz"
+hash = "sha256-4uxGaRTa+chGnXjwqTF/LKB/Zw5lD06KXSueAvQzV0M="
+typstDeps = []
+description = "Gnuplot in Typst"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://github.com/KNnut/neoplot"
+
 [neoplot."0.0.3"]
 url = "https://packages.typst.org/preview/neoplot-0.0.3.tar.gz"
 hash = "sha256-zkXZL1Ed9oBVGiuS+pMrT94XFmAFVBIHxdOa6NePXj4="
@@ -17590,6 +19938,16 @@ license = [
 ]
 homepage = "https://github.com/baptiste/nutshell"
 
+[oasis-align."0.3.1"]
+url = "https://packages.typst.org/preview/oasis-align-0.3.1.tar.gz"
+hash = "sha256-im7UcpKos+OTsgH0Pqlk0Etkn++HjEIRDT0NuiT+L/w="
+typstDeps = []
+description = "Cleanly place content side by side with equal heights using automatic content sizing"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jdpieck/oasis-align"
+
 [oasis-align."0.3.0"]
 url = "https://packages.typst.org/preview/oasis-align-0.3.0.tar.gz"
 hash = "sha256-pzOzbLP3sjwDkGKefcqnPFkjyDdQ6s3nQQg3j2+l8QQ="
@@ -17665,6 +20023,16 @@ license = [
 ]
 homepage = "https://github.com/0x6b/typst-octique"
 
+[october."1.0.1"]
+url = "https://packages.typst.org/preview/october-1.0.1.tar.gz"
+hash = "sha256-K8QcZf0V39rDdc/7qPe8oJHC5AnwiwhxDSlKUkus810="
+typstDeps = []
+description = "Simple printable year calendar"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/extua/october"
+
 [october."1.0.0"]
 url = "https://packages.typst.org/preview/october-1.0.0.tar.gz"
 hash = "sha256-WuWV1/OseIvGufcqq7BFO4ynII3V3Q9dI9QDJfuI7bE="
@@ -17831,6 +20199,16 @@ license = [
 ]
 homepage = "https://github.com/flavio20002/typst-orange-template"
 
+[orchid."0.1.0"]
+url = "https://packages.typst.org/preview/orchid-0.1.0.tar.gz"
+hash = "sha256-5dq9z9KL8EPbj03aOhQEIRNQ+OLKVNHqSMn7vt1WjmE="
+typstDeps = []
+description = "ORCID identifier tooling inspired from the LaTeX package ORCID link"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/jassielof/typst-packages"
+
 [ori."0.2.3"]
 url = "https://packages.typst.org/preview/ori-0.2.3.tar.gz"
 hash = "sha256-OFOrz5bKfy8ch9kStWAZJTPi2fivOJXnH52+kQJMYOE="
@@ -17911,6 +20289,16 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/typst-ori"
 
+[orionotes."0.1.0"]
+url = "https://packages.typst.org/preview/orionotes-0.1.0.tar.gz"
+hash = "sha256-+fjwfU6s6ZDZ5/2gmevcbTBZbjE17O+plZgIL3Cshuc="
+typstDeps = []
+description = "Take book like notes of entire university courses"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/andrea-orione/orionotes"
+
 [ostfriesen-layout."0.1.0"]
 url = "https://packages.typst.org/preview/ostfriesen-layout-0.1.0.tar.gz"
 hash = "sha256-LjQb2C6xpIBvOMPhgr3bXmmJrPggk/wB7YNDsgSCAR0="
@@ -17985,6 +20373,18 @@ license = [
 ]
 homepage = "https://github.com/aarneng/Outline-Summary"
 
+[outrageous."0.4.1"]
+url = "https://packages.typst.org/preview/outrageous-0.4.1.tar.gz"
+hash = "sha256-C02a5Fm2oo9fb5oh6zRM5Uqc495gYyI7x5NV3LQNI+Y="
+typstDeps = [
+    "i-figured_0_2_4",
+]
+description = "Easier customization of outline entries"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/RubixDev/typst-outrageous"
+
 [outrageous."0.4.0"]
 url = "https://packages.typst.org/preview/outrageous-0.4.0.tar.gz"
 hash = "sha256-cBUYjaxeeRbZhoLeLPmLM/mUxeutjG5QOmBqslJUeO8="
@@ -18039,6 +20439,16 @@ license = [
 ]
 homepage = "https://gitlab.com/doggobit/typst-owlbear"
 
+[oxdraw."0.1.0"]
+url = "https://packages.typst.org/preview/oxdraw-0.1.0.tar.gz"
+hash = "sha256-L+boejcN9ATCubeMkXdTPfrg/rGzr464zVwz5x913oU="
+typstDeps = []
+description = "A plugin for visualizing Mermaid diagrams, built on top of oxdraw"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-oxdraw"
+
 [oxifmt."1.0.0"]
 url = "https://packages.typst.org/preview/oxifmt-1.0.0.tar.gz"
 hash = "sha256-RtGKdyiX2kJbUjChPohSGNeYOKVlI2VM0k1uFaEqDC8="
@@ -18105,6 +20515,30 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/paiagram"
 
+[pannotyp."0.0.1"]
+url = "https://packages.typst.org/preview/pannotyp-0.0.1.tar.gz"
+hash = "sha256-uYYkP+fsvpDcB5GG2ZoRxL7EzE7NG871mGUUP4GNhK4="
+typstDeps = [
+    "valkyrie_0_2_2",
+]
+description = "Hungarian language support: captions, quotes, helper functions"
+license = [
+    "CC0-1.0",
+]
+homepage = "https://codeberg.org/voroskoi/PannoTyp"
+
+[para-lipics."0.1.3"]
+url = "https://packages.typst.org/preview/para-lipics-0.1.3.tar.gz"
+hash = "sha256-qZKebZ3G4X0SfON3w/yTQ4zj0fX1SBTtjK1q9RYpXW4="
+typstDeps = [
+    "ctheorems_1_1_3",
+]
+description = "A LIPIcs-style template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/para-lipics/para-lipics/"
+
 [para-lipics."0.1.2"]
 url = "https://packages.typst.org/preview/para-lipics-0.1.2.tar.gz"
 hash = "sha256-jnhebK659+ANmZTBJ3E18lVPZohCTICbK788KxtHaeI="
@@ -18115,6 +20549,19 @@ license = [
 ]
 homepage = "https://github.com/para-lipics/para-lipics/"
 
+[parcio-slides."0.1.2"]
+url = "https://packages.typst.org/preview/parcio-slides-0.1.2.tar.gz"
+hash = "sha256-N4I3HDS5GknShsJNDr3hWHXS2Fch4rewc6UWerDtkqc="
+typstDeps = [
+    "polylux_0_4_0",
+    "subpar_0_2_2",
+]
+description = "A simple polylux slide template based on the ParCIO working group at OvGU Magdeburg"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/xkevio/parcio-typst/"
+
 [parcio-slides."0.1.1"]
 url = "https://packages.typst.org/preview/parcio-slides-0.1.1.tar.gz"
 hash = "sha256-iOXl+QEOSLYkGNzbHDVckikJGSLV4z/6f+625Gmwmfg="
@@ -18141,6 +20588,19 @@ license = [
 ]
 homepage = "https://github.com/xkevio/parcio-typst/"
 
+[parcio-thesis."0.2.3"]
+url = "https://packages.typst.org/preview/parcio-thesis-0.2.3.tar.gz"
+hash = "sha256-jk2Y6GCdKicvO/ZnLLUfpBaZ4v9lMCB0i+I0UYDjNoc="
+typstDeps = [
+    "drafting_0_2_2",
+    "subpar_0_2_2",
+]
+description = "A simple thesis template based on the ParCIO working group at OvGU Magdeburg"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/xkevio/parcio-typst/"
+
 [parcio-thesis."0.2.2"]
 url = "https://packages.typst.org/preview/parcio-thesis-0.2.2.tar.gz"
 hash = "sha256-xcHPtq+d6hpGlMfP74XK5mokzp+lFtFDgEC2FPBu1FI="
@@ -18225,6 +20685,30 @@ license = [
 ]
 homepage = "https://github.com/QuadnucYard/pavemat"
 
+[payqr-swiss."0.4.1"]
+url = "https://packages.typst.org/preview/payqr-swiss-0.4.1.tar.gz"
+hash = "sha256-eTih4Yh88VfUvnfDRj3OTspaoD68/iSES9gUITHNLMY="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "A Swiss QR bill generator for Typst"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
+
+[payqr-swiss."0.4.0"]
+url = "https://packages.typst.org/preview/payqr-swiss-0.4.0.tar.gz"
+hash = "sha256-qoUe//NpTvyjJknTfNBdw8cFWjrJIqIwhN3kaHWd2GE="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "A Swiss QR bill generator for Typst"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
+
 [payqr-swiss."0.3.0"]
 url = "https://packages.typst.org/preview/payqr-swiss-0.3.0.tar.gz"
 hash = "sha256-QPwRSwW0nxGZ3ZwTv1aV6r+GVepyjqdMrdOgjLk7N24="
@@ -18261,6 +20745,16 @@ license = [
 ]
 homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
 
+[pc-letter."0.3.0"]
+url = "https://packages.typst.org/preview/pc-letter-0.3.0.tar.gz"
+hash = "sha256-yCQ2S4RF6pfdteQdIFqq695szCubKw8d0s5+sbaQJVU="
+typstDeps = []
+description = "A simple letter template for personal correspondence"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/thatfloflo/typst-pc-letter"
+
 [pc-letter."0.2.0"]
 url = "https://packages.typst.org/preview/pc-letter-0.2.0.tar.gz"
 hash = "sha256-d0KtOAAXGm5rTa72AkOyzwaKQmQvLGMa/XpwL5j33JI="
@@ -18391,6 +20885,42 @@ license = [
 ]
 homepage = "https://github.com/jonaspleyer/peace-of-posters"
 
+[peano."0.2.1"]
+url = "https://packages.typst.org/preview/peano-0.2.1.tar.gz"
+hash = "sha256-gBGqqt5tigd7kO/70Uh0mnrrT6dD68gUwTM7JoJgzQY="
+typstDeps = [
+    "elembic_1_1_1",
+    "oxifmt_1_0_0",
+]
+description = "A mathematics utility library providing specialized number types, number theory operations and a variety of math functions, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vanleefxp/peano_typ"
+
+[peano."0.2.0"]
+url = "https://packages.typst.org/preview/peano-0.2.0.tar.gz"
+hash = "sha256-S4rY4lbxsrSob2yJr1mJ/HuHq9IwIFI+bkPiG3YixdI="
+typstDeps = [
+    "elembic_1_1_1",
+    "oxifmt_1_0_0",
+]
+description = "A mathematics utility library providing specialized number types, number theory operations and special mathematic functions, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vanleefxp/peano_typ"
+
+[peano."0.1.0"]
+url = "https://packages.typst.org/preview/peano-0.1.0.tar.gz"
+hash = "sha256-H8BXioG+9vU/2/27dsIWtbQRPweTsfbsr3ICdXtQeRI="
+typstDeps = []
+description = "A mathematics utility library providing specialized number types, number theory operations and special mathematic functions, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vanleefxp/peano_typ"
+
 [penpo."0.1.0"]
 url = "https://packages.typst.org/preview/penpo-0.1.0.tar.gz"
 hash = "sha256-vrlqER4diWEetWCGrv8nNigwfzIjVBHF8HqBDyekuQY="
@@ -18413,6 +20943,62 @@ license = [
 ]
 homepage = "https://github.com/Servostar/typst-percencode"
 
+[pergamon."0.5.0"]
+url = "https://packages.typst.org/preview/pergamon-0.5.0.tar.gz"
+hash = "sha256-E/HeIUVUOZq2tqX1vCQzKq6CnDo1TUizPBXk75JHmfU="
+typstDeps = [
+    "citegeist_0_2_0",
+    "nth_1_0_1",
+    "oxifmt_1_0_0",
+]
+description = "Biblatex-style reference management for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/pergamon"
+
+[pergamon."0.4.0"]
+url = "https://packages.typst.org/preview/pergamon-0.4.0.tar.gz"
+hash = "sha256-PI0ugrQIBpdvDZBLvHCNcV75lndbFMm7uVpY6GGpVuc="
+typstDeps = [
+    "citegeist_0_2_0",
+    "nth_1_0_1",
+    "oxifmt_1_0_0",
+]
+description = "Biblatex-style reference management for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/pergamon"
+
+[pergamon."0.3.2"]
+url = "https://packages.typst.org/preview/pergamon-0.3.2.tar.gz"
+hash = "sha256-q/hvnDxaC1tDCvvY11Fiazsp80vNXS/feuA4EDCpKcI="
+typstDeps = [
+    "citegeist_0_2_0",
+    "nth_1_0_1",
+    "oxifmt_1_0_0",
+]
+description = "Biblatex-style reference management for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/pergamon"
+
+[pergamon."0.3.1"]
+url = "https://packages.typst.org/preview/pergamon-0.3.1.tar.gz"
+hash = "sha256-JDO73H4+REjLEe2PGeMyTwHxCk3JRS4QJGoEXIYbS48="
+typstDeps = [
+    "citegeist_0_2_0",
+    "nth_1_0_1",
+    "oxifmt_1_0_0",
+]
+description = "Biblatex-style reference management for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/pergamon"
+
 [pergamon."0.3.0"]
 url = "https://packages.typst.org/preview/pergamon-0.3.0.tar.gz"
 hash = "sha256-7LHGXM4oCRPxrvibuVtsvtKXlR7TnpWydi7CjEShNpE="
@@ -18505,6 +21091,26 @@ license = [
 ]
 homepage = "https://github.com/talal/pesha"
 
+[physica."0.9.7"]
+url = "https://packages.typst.org/preview/physica-0.9.7.tar.gz"
+hash = "sha256-YIhz9AiVFZlwsrY+xX0Xu+MQjdX+Q5Spy3AUa0ZDKmw="
+typstDeps = []
+description = "Math constructs for science and engineering: derivative, differential, vector field, matrix, tensor, Dirac braket, hbar, transpose, conjugate, many operators, and more"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Leedehai/typst-physics"
+
+[physica."0.9.6"]
+url = "https://packages.typst.org/preview/physica-0.9.6.tar.gz"
+hash = "sha256-ZmfSkFuE4Ba9NVKhJPS3592gQMbhYNbqLyc4LH/mpzg="
+typstDeps = []
+description = "Math constructs for science and engineering: derivative, differential, vector field, matrix, tensor, Dirac braket, hbar, transpose, conjugate, many operators, and more"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Leedehai/typst-physics"
+
 [physica."0.9.5"]
 url = "https://packages.typst.org/preview/physica-0.9.5.tar.gz"
 hash = "sha256-A+rbcnST7OvNG8BLKc5I8pyEkEjDeXmOPFq1M7t9ptg="
@@ -18882,6 +21488,18 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[playwright."0.1.0"]
+url = "https://packages.typst.org/preview/playwright-0.1.0.tar.gz"
+hash = "sha256-mr5VZawbEz6L8TZK+pKCS+p15eg1AT+yT/7oDFUIWSo="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Dramatist's Guild guidelines oriented formatting for stageplays"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/rikashore/typst-playwright"
+
 [pleast."0.3.0"]
 url = "https://packages.typst.org/preview/pleast-0.3.0.tar.gz"
 hash = "sha256-KtfRh4AI/3LKEqv+nbIK5pMRUtxP6+cZMys9EHqBo7o="
@@ -18990,6 +21608,26 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/typst-pointless-size"
 
+[polario-frame."1.0.0"]
+url = "https://packages.typst.org/preview/polario-frame-1.0.0.tar.gz"
+hash = "sha256-bPN8t8UvTTEk8KL8trXxs9xtCCe+eL6g4ESZZzkZ1Go="
+typstDeps = []
+description = "A Collection of Photo Frame Templates"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/NPCRay/polario-frame"
+
+[polario-frame."0.1.0"]
+url = "https://packages.typst.org/preview/polario-frame-0.1.0.tar.gz"
+hash = "sha256-AbV01UhfQTx9gza2ls1UXBumnDVwtu0Q773scRCAUbU="
+typstDeps = []
+description = "A Collection of Photo Frame Templates"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/NPCRay/polario-frame"
+
 [politemplate."0.1.0"]
 url = "https://packages.typst.org/preview/politemplate-0.1.0.tar.gz"
 hash = "sha256-vfQsAiCVy2mDhRE/Uab7WpvDM4dNZALaSSpi/OM2oXs="
@@ -19003,6 +21641,49 @@ license = [
 ]
 homepage = "https://github.com/AlanJs26/politemplate"
 
+[polito-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/polito-thesis-0.1.2.tar.gz"
+hash = "sha256-rGdXT+DAf+wXU3ZjQCXql9A66BPgJKx0RP0NwPvzGOk="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Thesis at Politecnico di Torino (unofficial"
+license = [
+    "MIT-0",
+]
+
+[polito-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/polito-thesis-0.1.1.tar.gz"
+hash = "sha256-7NslkDlAoEDJFJ02z2rO8CSoqJr0Vrg9oKHqDSbVjKM="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Thesis at Politecnico di Torino (unofficial"
+license = [
+    "MIT-0",
+]
+
+[polito-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/polito-thesis-0.1.0.tar.gz"
+hash = "sha256-3Bv1Y4wYWGPeMKU/+OjpgmTdZODenOurOCfkqleV+eQ="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Thesis at Politecnico di Torino (unofficial"
+license = [
+    "MIT-0",
+]
+
+[pollux."0.1.0"]
+url = "https://packages.typst.org/preview/pollux-0.1.0.tar.gz"
+hash = "sha256-Acza3hS5GS83WHTfXve75a3ke/zWKJ2gyzkB1gIwBy4="
+typstDeps = []
+description = "A clean and minimal academic poster template inspired by gemini"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/taka255/pollux"
+
 [polylux."0.4.0"]
 url = "https://packages.typst.org/preview/polylux-0.4.0.tar.gz"
 hash = "sha256-bhceuU/TCLHCItOw0EPWUIm/fraa4YzVZxbgvIlqYtk="
@@ -19033,6 +21714,16 @@ license = [
 ]
 homepage = "https://github.com/andreasKroepelin/polylux"
 
+[polytonoi."0.2.0"]
+url = "https://packages.typst.org/preview/polytonoi-0.2.0.tar.gz"
+hash = "sha256-J3+Bn6+/0lqaaYPIEANAOU5HN+QRuudLY440srIsW84="
+typstDeps = []
+description = "Renders Roman letters into polytonic Greek"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/dei-layborer/polytonoi"
+
 [polytonoi."0.1.0"]
 url = "https://packages.typst.org/preview/polytonoi-0.1.0.tar.gz"
 hash = "sha256-fhjq+Sdl5G6dJTbbdNGDmeCyh5mes/Chyj8IG2Hc2OI="
@@ -19067,6 +21758,16 @@ license = [
 ]
 homepage = "https://github.com/baptiste/poster-syndrome"
 
+[postercise."0.2.0"]
+url = "https://packages.typst.org/preview/postercise-0.2.0.tar.gz"
+hash = "sha256-o9Hsif60VMwvtpn0XswSXIC1HnNCs9KmQOGi4/qRG5s="
+typstDeps = []
+description = "Postercise allows users to easily create academic research posters with different themes using Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dangh3014/postercise/"
+
 [postercise."0.1.0"]
 url = "https://packages.typst.org/preview/postercise-0.1.0.tar.gz"
 hash = "sha256-QMTn5TcAstahWnqU0OCCir2fU9NEd1nym/2gJk450Ec="
@@ -19104,11 +21805,31 @@ typstDeps = [
     "codly_0_2_0",
     "tidy_0_2_0",
 ]
-description = "library for extracting metadata for preprocessing from a typst document"
+description = "library for extracting metadata for preprocessing from a typst document"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SillyFreak/typst-prequery"
+
+[presentate."0.2.2"]
+url = "https://packages.typst.org/preview/presentate-0.2.2.tar.gz"
+hash = "sha256-chpQGr7FYj0C12EHZiq0bLQKyevWI4eWtvG2Z7TKMBk="
+typstDeps = []
+description = "A package to create slides with ease"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
+[presentate."0.2.1"]
+url = "https://packages.typst.org/preview/presentate-0.2.1.tar.gz"
+hash = "sha256-MqADWFU3M5aPLAOczrJNH6Ls6v3lPoId5ISoRNsyUts="
+typstDeps = []
+description = "A package to create slides with ease"
 license = [
     "MIT",
 ]
-homepage = "https://github.com/SillyFreak/typst-prequery"
+homepage = "https://github.com/pacaunt/typst-presentate"
 
 [presentate."0.2.0"]
 url = "https://packages.typst.org/preview/presentate-0.2.0.tar.gz"
@@ -19225,6 +21946,19 @@ license = [
 ]
 homepage = "https://github.com/Jac-Zac/project-isi-zac.git"
 
+[prometeu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/prometeu-thesis-0.1.0.tar.gz"
+hash = "sha256-6vE+weAieHaj2yLC+HgLeYipkccapzAqd7La9TFPEuc="
+typstDeps = [
+    "glossy_0_8_0",
+    "in-dexter_0_7_2",
+]
+description = "Thesis template for University of Minho"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chicoferreira/prometeu-thesis"
+
 [prooftrees."0.1.0"]
 url = "https://packages.typst.org/preview/prooftrees-0.1.0.tar.gz"
 hash = "sha256-ZT9zOgl/6lXC9NIUTV7Rzl57pZbS3WROx4fQlBmALcQ="
@@ -19235,6 +21969,22 @@ license = [
 ]
 homepage = "https://github.com/david-davies/typst-prooftree"
 
+[proteograph."0.2.1"]
+url = "https://packages.typst.org/preview/proteograph-0.2.1.tar.gz"
+hash = "sha256-Z5k5NVH6k4ZAApF2Ir6IhgVRRltKEhB52omrovdFqqE="
+typstDeps = [
+    "codly_1_3_0",
+    "fletcher_0_5_8",
+    "lilaq_0_5_0",
+    "tidy_0_4_3",
+    "tiptoe_0_3_2",
+]
+description = "A package to visualise proteomics data"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/olangella/proteograph"
+
 [proteograph."0.2.0"]
 url = "https://packages.typst.org/preview/proteograph-0.2.0.tar.gz"
 hash = "sha256-OWLh2tRcVqXeh2HxUH/k9gpydyWaMlCrVXgfceBuKQE="
@@ -19279,6 +22029,18 @@ license = [
 ]
 homepage = "https://github.com/sdiebolt/psl-thesis"
 
+[pubmatter."0.2.2"]
+url = "https://packages.typst.org/preview/pubmatter-0.2.2.tar.gz"
+hash = "sha256-E3nkHXbtVmZE7dYl+NjhoJoDzXMGyQ36l2hMqDTupNQ="
+typstDeps = [
+    "scienceicons_0_1_0",
+]
+description = "Parse, normalize and show publication frontmatter, including authors and affiliations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/continuous-foundation/pubmatter"
+
 [pubmatter."0.2.1"]
 url = "https://packages.typst.org/preview/pubmatter-0.2.1.tar.gz"
 hash = "sha256-PuuXzQfKFtL+MYsftUaDnaQBK5LOo6EtcMzpkae0XgE="
@@ -19906,6 +22668,25 @@ license = [
     "MIT",
 ]
 
+[quiztime."0.1.0"]
+url = "https://packages.typst.org/preview/quiztime-0.1.0.tar.gz"
+hash = "sha256-q2UqT3jZPI9LdGKbC7Eq1f2QcsSAaGC6IUrpDQoCIpU="
+typstDeps = []
+description = "Create little quizzes"
+license = [
+    "MIT",
+]
+
+[quonom."0.1.0"]
+url = "https://packages.typst.org/preview/quonom-0.1.0.tar.gz"
+hash = "sha256-E0fP0mQ3jQLOa3oBWqrhafdO+5H5RvaMj02jBuco5fA="
+typstDeps = []
+description = "Manually and automatically typeset synthetic division"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/atraphaxia/quonom"
+
 [railynx."0.1.0"]
 url = "https://packages.typst.org/preview/railynx-0.1.0.tar.gz"
 hash = "sha256-WrucV9+nwnSdKuxbry1n1/Itmtw145j0gY/0lA8/asU="
@@ -19916,6 +22697,16 @@ license = [
 ]
 homepage = "https://github.com/yusancky/railynx"
 
+[ready-acm-dtu-ux."0.1.0"]
+url = "https://packages.typst.org/preview/ready-acm-dtu-ux-0.1.0.tar.gz"
+hash = "sha256-iBPQniPBZ3CAbBU8z8atUeLkTWuMyeYh68Fz7L6InT4="
+typstDeps = []
+description = "The ACM-based template for UX Design Prototyping / UX Engineering assignments at Technical University of Denmark (DTU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/deme3/ready-acm-dtu-ux"
+
 [realhats."0.1.0"]
 url = "https://packages.typst.org/preview/realhats-0.1.0.tar.gz"
 hash = "sha256-Ek0AqBU3af+tWe/JthyKtxuTpNRN8xZac2O20Aaik5g="
@@ -19929,6 +22720,16 @@ license = [
     "MIT",
 ]
 
+[red-agora."0.1.2"]
+url = "https://packages.typst.org/preview/red-agora-0.1.2.tar.gz"
+hash = "sha256-1Lr9+LqKq0ms/ZNbnOuZlZomVClGG73T1s4f2S2kxOI="
+typstDeps = []
+description = "A Typst template to quickly scaffold a report for your projects and internships at ENSIAS"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/essmehdi/ensias-report-template"
+
 [red-agora."0.1.1"]
 url = "https://packages.typst.org/preview/red-agora-0.1.1.tar.gz"
 hash = "sha256-K35bSciizmhhCU9hHlkPg2+wR8VCsQeTvisO/kuwVOU="
@@ -20014,6 +22815,16 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_Lab_Report"
 
+[resumania."1.0.0"]
+url = "https://packages.typst.org/preview/resumania-1.0.0.tar.gz"
+hash = "sha256-HD6QAPXdwA9lWpA1Je9VWznk+sHcQf6x6xbfP/ihZRQ="
+typstDeps = []
+description = "Procedural resume building"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kcmw3e/resumania"
+
 [resume-ng."1.0.0"]
 url = "https://packages.typst.org/preview/resume-ng-1.0.0.tar.gz"
 hash = "sha256-AdbHp43Y3bxwYH5qRPRl1bML/G1tACO4IoKL9wv/Ot0="
@@ -20060,6 +22871,33 @@ license = [
 ]
 homepage = "https://github.com/xkevio/retrofit"
 
+[revtyp."0.14.0"]
+url = "https://packages.typst.org/preview/revtyp-0.14.0.tar.gz"
+hash = "sha256-asqeaqDTU3vqgbmBBLOlDBHuiICOj7FLdiZnISPIpKQ="
+typstDeps = [
+    "glossy_0_7_0",
+    "lilaq_0_5_0",
+    "physica_0_9_7",
+    "scienceicons_0_1_0",
+    "zero_0_5_0",
+]
+description = "Template for APS PRAB styled papers"
+license = [
+    "GPL-3.0-only",
+    "MIT-0",
+]
+homepage = "https://github.com/eltos/accelerated-jacow/"
+
+[rexllent."0.4.0"]
+url = "https://packages.typst.org/preview/rexllent-0.4.0.tar.gz"
+hash = "sha256-p8Q+sCQD/gAi77mPNuEUdONPQW7OqfrRmwyrIYGY6Xw="
+typstDeps = []
+description = "Parsing xlsx file into a typst table, powered by wasm"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-rexllent"
+
 [rexllent."0.3.4"]
 url = "https://packages.typst.org/preview/rexllent-0.3.4.tar.gz"
 hash = "sha256-vttv5PO3TNh0ESBwNZ31djSTY6VHawr2nVpSV36o+0A="
@@ -20160,6 +22998,18 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[ribbony."0.1.0"]
+url = "https://packages.typst.org/preview/ribbony-0.1.0.tar.gz"
+hash = "sha256-5igzc/BcfOTMeO7kHaGLgv3x6lyo4rGgufjNU+mOFzk="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Create Sankey and Chord (ribbon-like) diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/solstice23/typst-ribbony"
+
 [rich-counters."0.2.2"]
 url = "https://packages.typst.org/preview/rich-counters-0.2.2.tar.gz"
 hash = "sha256-anNF+VisQ0RKJn1M1/5wP/AlgQsmw2ifJk9jQ5Tj1MY="
@@ -20570,6 +23420,16 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[rustycure."0.2.0"]
+url = "https://packages.typst.org/preview/rustycure-0.2.0.tar.gz"
+hash = "sha256-ynf99DxqIwyd57H8FkTZfgOMMBEzZzFiy2Wgs02K4QY="
+typstDeps = []
+description = "Generate QR codes fast"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/fussgaenger/rustycure"
+
 [rustycure."0.1.0"]
 url = "https://packages.typst.org/preview/rustycure-0.1.0.tar.gz"
 hash = "sha256-Yg9JuGPi8xDGJ1+ulXvJK43d3r0j6ZEHqf5Lok1n7XU="
@@ -20682,6 +23542,36 @@ license = [
 ]
 homepage = "https://github.com/augustebaum/epfl-thesis-typst"
 
+[scholarly-tauthesis."0.17.4"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.17.4.tar.gz"
+hash = "sha256-ct9QTNU7lbbRZVsyL9C0NrE7JfbtW02l3vc8oL6fMOk="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.17.2"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.17.2.tar.gz"
+hash = "sha256-vn0J4XAxB/0r8x+KOhcnN5ZsOuiKdi97FsbTIKz6XkU="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.17.1"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.17.1.tar.gz"
+hash = "sha256-1WxnD2zbjofrrqm2KlUt2yqpqDi7Bn1lcfShC9CNWLE="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
 [scholarly-tauthesis."0.16.3"]
 url = "https://packages.typst.org/preview/scholarly-tauthesis-0.16.3.tar.gz"
 hash = "sha256-WkhIH+VBCYAyYT7z5MuYyPwrt8Hs3DeF5EteTT0aXaM="
@@ -20902,6 +23792,70 @@ license = [
 ]
 homepage = "https://github.com/curvenote/scienceicons"
 
+[scribbling-hm."0.1.4"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.4.tar.gz"
+hash = "sha256-VqQaytUS4GVmPBmsZDblqz45sY2EZpZXyLkdvxBSad0="
+typstDeps = [
+    "datify_1_0_0",
+    "glossarium_0_5_9",
+]
+description = "Unofficial Bachelor's thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
+[scribbling-hm."0.1.3"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.3.tar.gz"
+hash = "sha256-MtXoy2MkUm7MzLldsvucSPdAkzqqV/ATRG2lT6gas60="
+typstDeps = [
+    "datify_1_0_0",
+    "glossarium_0_5_9",
+]
+description = "Unofficial Bachelor's thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
+[scribbling-hm."0.1.2"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.2.tar.gz"
+hash = "sha256-BD1eD3jPaSwuiYIG2MXq92QjlM0zizz7Y/gw297Ql2E="
+typstDeps = [
+    "datify_1_0_0",
+    "glossarium_0_5_9",
+]
+description = "Unofficial Bachelor's thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
+[scribbling-hm."0.1.1"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.1.tar.gz"
+hash = "sha256-z7b5QrYxJc90QVSxnWcXy/GokxkBHdSTSZOykcAxr80="
+typstDeps = [
+    "datify_1_0_0",
+    "glossarium_0_5_9",
+]
+description = "Unofficial Bachelor's thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
+[scribbling-hm."0.1.0"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.0.tar.gz"
+hash = "sha256-fDG3yMwg5lQiNlD4Cv18RQHjBtFce3GVT4xQHN1Xyoo="
+typstDeps = [
+    "glossarium_0_5_9",
+]
+description = "Unofficial Bachelor's thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
 [scribe."0.2.0"]
 url = "https://packages.typst.org/preview/scribe-0.2.0.tar.gz"
 hash = "sha256-5kQWPcdwjplT624kYo5QTNX6efEkN0SGWCMgGZSRS4k="
@@ -21127,6 +24081,16 @@ license = [
 ]
 homepage = "https://github.com/Dregen-Yor/sdu-touying-simpl"
 
+[sela."0.1.0"]
+url = "https://packages.typst.org/preview/sela-0.1.0.tar.gz"
+hash = "sha256-kYQKyZzTzVAABvVt+L0eiIT1fXg64WmP/RexwmhSPQE="
+typstDeps = []
+description = "Select elements whose fields have any of the given values, without repeating `selector.or"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/YDX-2147483647/typst-sela"
+
 [self-example."0.1.0"]
 url = "https://packages.typst.org/preview/self-example-0.1.0.tar.gz"
 hash = "sha256-yOJqy0t0n+4PnRrmETEVhg7zvuoTzdGuXjkFN23k/P0="
@@ -21265,6 +24229,16 @@ license = [
 ]
 homepage = "https://github.com/shaneworld/HHU-Thesis-Template"
 
+[sheetstorm."0.4.0"]
+url = "https://packages.typst.org/preview/sheetstorm-0.4.0.tar.gz"
+hash = "sha256-sWbpNlwTtWRL4bO8FBCMmfFcEMDZjEd3aKlxcOxyDFQ="
+typstDeps = []
+description = "A template for assignment sheets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rabuu/sheetstorm"
+
 [sheetstorm."0.3.3"]
 url = "https://packages.typst.org/preview/sheetstorm-0.3.3.tar.gz"
 hash = "sha256-HDm3UT7rQzDvUIgE5v+cYxT6UPdx44prtNnP72PDAOU="
@@ -21295,6 +24269,18 @@ license = [
 ]
 homepage = "https://github.com/rabuu/sheetstorm"
 
+[shiroa."0.3.0"]
+url = "https://packages.typst.org/preview/shiroa-0.3.0.tar.gz"
+hash = "sha256-UWoqFcxRMdOSOjuV8Ten+PyCofGNOS7M2XWwNcYIKd4="
+typstDeps = [
+    "based_0_2_0",
+]
+description = "A simple tool for creating modern online books in pure typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/shiroa"
+
 [shiroa."0.2.3"]
 url = "https://packages.typst.org/preview/shiroa-0.2.3.tar.gz"
 hash = "sha256-Yb2tdrqI1j/hZDV0gBctZssJaj3b7qqVVfCQ6BhG5uY="
@@ -21365,6 +24351,30 @@ license = [
 ]
 homepage = "https://github.com/Myriad-Dreamin/shiroa"
 
+[shiroa-mdbook."0.3.0"]
+url = "https://packages.typst.org/preview/shiroa-mdbook-0.3.0.tar.gz"
+hash = "sha256-GGi7QaJgu6T0pGHr0LHmxIJDj8hhVxDkzYNGsoPrOBA="
+typstDeps = [
+    "shiroa_0_3_0",
+]
+description = "The mdbook theme is a modern, responsive theme for [Shiroa](https://github.com/Myriad-Dreamin/shiroa/), inspired by the mdbook"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/shiroa"
+
+[shiroa-starlight."0.3.0"]
+url = "https://packages.typst.org/preview/shiroa-starlight-0.3.0.tar.gz"
+hash = "sha256-lWsNe1YiIgQ91QQFm+CUwSyaFO/jAU4nkmQ2pFnsafs="
+typstDeps = [
+    "shiroa_0_3_0",
+]
+description = "The starlight theme is a modern, responsive theme for [Shiroa](https://github.com/Myriad-Dreamin/shiroa/), inspired by the Astro Starlight"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/shiroa"
+
 [showman."0.1.2"]
 url = "https://packages.typst.org/preview/showman-0.1.2.tar.gz"
 hash = "sha256-3Ueq4axPi/YUoqI9yUUfiz7MXBQhxr1Vm+h6s7v0UoM="
@@ -21627,6 +24637,16 @@ license = [
 ]
 homepage = "https://github.com/shuosc/SHU-Bachelor-Thesis-Typst"
 
+[shuxuejuan."0.1.3"]
+url = "https://packages.typst.org/preview/shuxuejuan-0.1.3.tar.gz"
+hash = "sha256-hxob0sNSq0Tk2e68l6HnADgtWfPmPB7+AN5bMlvENPU="
+typstDeps = []
+description = "A simple template for math exam in Chinese"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/VWWVVW/shuxuejuan"
+
 [shuxuejuan."0.1.2"]
 url = "https://packages.typst.org/preview/shuxuejuan-0.1.2.tar.gz"
 hash = "sha256-oLT87kWugcdSIUGHlM89j+j15BcXA0PK+Yl3VJWrs3s="
@@ -21928,6 +24948,30 @@ license = [
 ]
 homepage = "https://github.com/chillcicada/simple-handout-template"
 
+[simple-inria-touying-theme."0.1.1"]
+url = "https://packages.typst.org/preview/simple-inria-touying-theme-0.1.1.tar.gz"
+hash = "sha256-hil8KBmo7ubWj6fku+JFjRbOy0uZfOye8LYFUb5GJ1Y="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Touying slides theme approximating Inria's graphical chart"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.inria.fr/soliman/inria-touying-theme"
+
+[simple-inria-touying-theme."0.1.0"]
+url = "https://packages.typst.org/preview/simple-inria-touying-theme-0.1.0.tar.gz"
+hash = "sha256-DjKSO+CRkrpGel0iLSmJD3xESIKHbAqTN3qyo+wRaHI="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Touying slides theme approximating Inria's graphical chart"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.inria.fr/soliman/inria-touying-theme"
+
 [simple-ntnu-report."0.1.0"]
 url = "https://packages.typst.org/preview/simple-ntnu-report-0.1.0.tar.gz"
 hash = "sha256-nTqMzQDZGzBaFRjEBK3HFJkCy6XQE4w6MoyEKpZaE2E="
@@ -21953,6 +24997,16 @@ license = [
 ]
 homepage = "https://github.com/mathias-aparicio/simple-preavis"
 
+[simple-technical-resume."0.1.1"]
+url = "https://packages.typst.org/preview/simple-technical-resume-0.1.1.tar.gz"
+hash = "sha256-/P72crwL3pqiHqKCCuZy/lzvv86CYams967bTppcCrE="
+typstDeps = []
+description = "A simple technical resume designed to fit within a page and work well with ATS"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/steadyfall/simple-technical-resume-template"
+
 [simple-technical-resume."0.1.0"]
 url = "https://packages.typst.org/preview/simple-technical-resume-0.1.0.tar.gz"
 hash = "sha256-XzLJthRwSu8YvkdmzbyT7l9deqarweOQoFbT11+5H6A="
@@ -22221,6 +25275,36 @@ license = [
 ]
 homepage = "https://github.com/Bi0T1N/typst-socialhub-fa"
 
+[solo-lu-df."0.1.3"]
+url = "https://packages.typst.org/preview/solo-lu-df-0.1.3.tar.gz"
+hash = "sha256-kkILSt3dLXJd3/HXjPX0fLyI5JQGPZ3k05Tog4Mt3w8="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Latvia, Computer Science programme"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
+[solo-lu-df."0.1.2"]
+url = "https://packages.typst.org/preview/solo-lu-df-0.1.2.tar.gz"
+hash = "sha256-8Vv73ncjKoH2MG+YKQTrF/mARyTKnHpFAWqXy69O8wg="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Latvia, Computer Science programme"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
+[solo-lu-df."0.1.1"]
+url = "https://packages.typst.org/preview/solo-lu-df-0.1.1.tar.gz"
+hash = "sha256-hkEfnpsVLrN81pXoGxBLwh+gPZr0VOnDxtxISK6esb8="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Lativa, Computer Science programme"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
 [solo-lu-df."0.1.0"]
 url = "https://packages.typst.org/preview/solo-lu-df-0.1.0.tar.gz"
 hash = "sha256-9dQYiOOm0SuXFoQ+uJKMNLj4n95Vxs95BrhDjvCc20E="
@@ -22253,6 +25337,22 @@ license = [
 ]
 homepage = "https://codeberg.org/pfad.fr/typst-songbook"
 
+[songting-book."0.0.5"]
+url = "https://packages.typst.org/preview/songting-book-0.0.5.tar.gz"
+hash = "sha256-YLWBFB8rbKnJl4EkS+yoFjqTwC7CyhnNO5+fWXqO4UI="
+typstDeps = [
+    "hydra_0_6_2",
+    "i-figured_0_2_4",
+    "modern-nju-thesis_0_4_0",
+    "numbly_0_1_0",
+    "outrageous_0_4_0",
+]
+description = "Create Chinese-style books effortlessly using markup with built-in styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zhinenggongziliaoku/songting-book"
+
 [songting-book."0.0.4"]
 url = "https://packages.typst.org/preview/songting-book-0.0.4.tar.gz"
 hash = "sha256-+iCuTslAKUV1ZSChKFtYkpRPkTGRb1fRpsZDanF710c="
@@ -22482,11 +25582,28 @@ typstDeps = [
     "gentle-clues_0_9_0",
     "physica_0_9_3",
 ]
-description = "A loose recreation of the Springer Contributed Chapter template on Overleaf"
+description = "A loose recreation of the Springer Contributed Chapter template on Overleaf"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/JamesxX/springer-spaniel"
+
+[ssrn-scribe."0.9.1"]
+url = "https://packages.typst.org/preview/ssrn-scribe-0.9.1.tar.gz"
+hash = "sha256-RnkBzSVXeDqaX4UnsMp3LsOykgLydHPnxx3xMwLLiMU="
+typstDeps = [
+    "cetz_0_4_2",
+    "great-theorems_0_1_2",
+    "mitex_0_2_5",
+    "rich-counters_0_2_2",
+    "tablem_0_3_0",
+    "tablex_0_0_9",
+]
+description = "Personal working paper template for general doc and SSRN paper"
 license = [
-    "Unlicense",
+    "MIT",
 ]
-homepage = "https://github.com/JamesxX/springer-spaniel"
+homepage = "https://github.com/jxpeng98/Typst-Paper-Template"
 
 [ssrn-scribe."0.7.0"]
 url = "https://packages.typst.org/preview/ssrn-scribe-0.7.0.tar.gz"
@@ -22693,6 +25810,19 @@ license = [
 ]
 homepage = "https://github.com/Riley719/typst-statementsp"
 
+[staves."0.1.0"]
+url = "https://packages.typst.org/preview/staves-0.1.0.tar.gz"
+hash = "sha256-lA6Sh712z5wIUziPNOIsUEJqDij98eKUW/RLznNlDhA="
+typstDeps = [
+    "cetz_0_4_2",
+    "suiji_0_4_0",
+]
+description = "Draw musical clefs and key signatures"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mdavis-xyz/staves-typst"
+
 [stellar-iac."0.5.0"]
 url = "https://packages.typst.org/preview/stellar-iac-0.5.0.tar.gz"
 hash = "sha256-lZqPmrK+Mdip7bI8h5UwgoMjC91AEWkuhAKKcHjU/Cg="
@@ -22747,6 +25877,18 @@ license = [
 ]
 homepage = "https://github.com/xbttkunhao/storytiles"
 
+[strath-maestrum."0.0.1"]
+url = "https://packages.typst.org/preview/strath-maestrum-0.0.1.tar.gz"
+hash = "sha256-XtcFheFuDXkNgwjXh9Rx7jVuKlfa3MjBWuYsKhf/H/g="
+typstDeps = [
+    "wordometer_0_1_5",
+]
+description = "A template that replicates the Strathclyde MAE Interim Report"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/barnaby2002/strath-mae-interimst"
+
 [structogrammer."0.1.2"]
 url = "https://packages.typst.org/preview/structogrammer-0.1.2.tar.gz"
 hash = "sha256-q0/P9yStQHs2dQDT820EfLUHMtu0pdIgFa9xn+dLtnM="
@@ -22798,6 +25940,18 @@ license = [
 ]
 homepage = "https://github.com/bratorange/stundenzettel.typ"
 
+[stv-vub-huisstijl."0.1.1"]
+url = "https://packages.typst.org/preview/stv-vub-huisstijl-0.1.1.tar.gz"
+hash = "sha256-7D5VZAk+sdzSk98TmLmDPmNOMsN6t/r7AqaReoTIbPk="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "An unofficial template to get the look of the Vrije Universiteit Brussel (VUB) huisstijl in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/WannesMalfait/vub-huisstijl-typst/"
+
 [stv-vub-huisstijl."0.1.0"]
 url = "https://packages.typst.org/preview/stv-vub-huisstijl-0.1.0.tar.gz"
 hash = "sha256-/6Fjn0MMOgye1F+U3hVUvKW96btm11rP52OGRpUWNDQ="
@@ -22897,6 +26051,18 @@ license = [
 ]
 homepage = "https://github.com/tingerrr/subpar"
 
+[suiji."0.5.0"]
+url = "https://packages.typst.org/preview/suiji-0.5.0.tar.gz"
+hash = "sha256-2V03DiXni+W2mz6w+FX2nW3XXiIOo14NR4gXMwshDeI="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A high efficient random number generator in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/liuguangxi/suiji"
+
 [suiji."0.4.0"]
 url = "https://packages.typst.org/preview/suiji-0.4.0.tar.gz"
 hash = "sha256-NG34Nbcxyq2OoK3wKBv88in0GNV6JK8mmCj9WBAY4bQ="
@@ -23347,6 +26513,16 @@ license = [
 ]
 homepage = "https://codeberg.org/innocent_zero/typst-resume"
 
+[symbolx."1.1.0"]
+url = "https://packages.typst.org/preview/symbolx-1.1.0.tar.gz"
+hash = "sha256-nimmvAlHLSmHehhe6u1mGTLmGSIQdycrRgRg6Y1wNAA="
+typstDeps = []
+description = "More powerful symbols"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/T0mstone/typst-symbolx"
+
 [symbolx."0.1.0"]
 url = "https://packages.typst.org/preview/symbolx-0.1.0.tar.gz"
 hash = "sha256-ST70rYDyS68qAjY7sI4seLYkXD1OnFa9qJrrLy/+IMc="
@@ -23700,6 +26876,16 @@ license = [
 ]
 homepage = "https://github.com/ntjess/typst-tada"
 
+[tally."0.1.2"]
+url = "https://packages.typst.org/preview/tally-0.1.2.tar.gz"
+hash = "sha256-clg1u6wsCJgpu0eYPjD35fSWNPwZ0PEIBN8SG+cgbv8="
+typstDeps = []
+description = "Automatically handle todos in your document"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/7ijme/tally"
+
 [tally."0.1.1"]
 url = "https://packages.typst.org/preview/tally-0.1.1.tar.gz"
 hash = "sha256-b9Q6Itgpob4usvHXdnpeZ3Tqhda+FtlspIW8mCvweXc="
@@ -23792,6 +26978,26 @@ license = [
 ]
 homepage = "https://github.com/MeheheCedy22/tatras-ieee"
 
+[tbl."0.1.1"]
+url = "https://packages.typst.org/preview/tbl-0.1.1.tar.gz"
+hash = "sha256-d8674QIrblNXW7Wdykhpn+fLIl8I+WEgMgjXLwNtC2o="
+typstDeps = []
+description = "Complex tables, written concisely"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/maxcrees/tbl.typ"
+
+[tbl."0.1.0"]
+url = "https://packages.typst.org/preview/tbl-0.1.0.tar.gz"
+hash = "sha256-FCHzmXLXhqWT0MeHSSCVw3qYzwWsapTKlzCzM2+obIY="
+typstDeps = []
+description = "Complex tables, written concisely"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/maxcrees/tbl.typ"
+
 [tbl."0.0.4"]
 url = "https://packages.typst.org/preview/tbl-0.0.4.tar.gz"
 hash = "sha256-fZsZB7yngWGBs5ezIXuwI4TJD3oCXcciNznv37GrWBI="
@@ -23902,6 +27108,54 @@ license = [
 ]
 homepage = "https://github.com/tshort/tblr"
 
+[tdtr."0.4.0"]
+url = "https://packages.typst.org/preview/tdtr-0.4.0.tar.gz"
+hash = "sha256-2SlnFbQgxjC7rUWKdlAp62z38OEXjkqCCUZLajP48NU="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
+[tdtr."0.3.0"]
+url = "https://packages.typst.org/preview/tdtr-0.3.0.tar.gz"
+hash = "sha256-w5vq12pQRTHuYF+YjZUCElXGu8WhJwXHLrBYLE7Rmbs="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
+[tdtr."0.2.0"]
+url = "https://packages.typst.org/preview/tdtr-0.2.0.tar.gz"
+hash = "sha256-JsS+NNe8j0MbOAQBvdYkddYYjp6hchqcqm9pxyk20bw="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
+[tdtr."0.1.0"]
+url = "https://packages.typst.org/preview/tdtr-0.1.0.tar.gz"
+hash = "sha256-iTYv2tmdK+ptnaIGRiTqXE+SFkY7DfnXvFzOcwVfCSc="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
 [teig."0.1.0"]
 url = "https://packages.typst.org/preview/teig-0.1.0.tar.gz"
 hash = "sha256-taQzGgt/CzFCPSHRBlOKWfSmIKcyMQKk4pseIw2iMTY="
@@ -23944,6 +27198,26 @@ license = [
 ]
 homepage = "https://github.com/vanleefxp/tesselate_typ"
 
+[testyfy."0.2.1"]
+url = "https://packages.typst.org/preview/testyfy-0.2.1.tar.gz"
+hash = "sha256-vYEhWzOCrS32Oagy0P7eOtg+AEPcd0zCN1XA48VUHJQ="
+typstDeps = []
+description = "Assert specific conditions and requirements"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://gitlab.com/hartang/typst/testyfy"
+
+[testyfy."0.2.0"]
+url = "https://packages.typst.org/preview/testyfy-0.2.0.tar.gz"
+hash = "sha256-5d0/b50mrwh7LaBSGMklan8I0VxTIYkQOgpjZr+S4b0="
+typstDeps = []
+description = "Assert specific conditions and requirements"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://gitlab.com/hartang/typst/testyfy"
+
 [text-dirr."1.0.0"]
 url = "https://packages.typst.org/preview/text-dirr-1.0.0.tar.gz"
 hash = "sha256-qn4cfK9i1f8ClTsrA0CM5+KLsEPVCUqgDEVUIQm4iqk="
@@ -24116,6 +27390,16 @@ license = [
 ]
 homepage = "https://github.com/TGM-HIT/typst-diploma-thesis"
 
+[theofig."0.1.0"]
+url = "https://packages.typst.org/preview/theofig-0.1.0.tar.gz"
+hash = "sha256-0++2dHCCoJGyw5XAjZLBwsP0z+LNrZQBuztSlXtmclA="
+typstDeps = []
+description = "Simple theorem environments based on std.figure"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Danila-Bain/typst-theorems"
+
 [theoretic."0.2.0"]
 url = "https://packages.typst.org/preview/theoretic-0.2.0.tar.gz"
 hash = "sha256-MYLu49+gFBfkSnmTqc7Nh9qsjstJMBB2BFDaQdQLddI="
@@ -24146,6 +27430,19 @@ license = [
 ]
 homepage = "https://github.com/nleanba/typst-theoretic"
 
+[theorion."0.4.1"]
+url = "https://packages.typst.org/preview/theorion-0.4.1.tar.gz"
+hash = "sha256-Kqa1mPUAuS4XGx6F4jc+EuBAK3lOouEDksPRWBYGFD0="
+typstDeps = [
+    "octique_0_1_1",
+    "showybox_2_0_4",
+]
+description = "Out-of-the-box, customizable and multilingual theorem environment package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OrangeX4/typst-theorion"
+
 [theorion."0.4.0"]
 url = "https://packages.typst.org/preview/theorion-0.4.0.tar.gz"
 hash = "sha256-jRF5VEUHq9OHi9t5UtnOtvzlpPr/zcIVnxqIdSeh4Og="
@@ -24451,6 +27748,24 @@ license = [
     "MIT",
 ]
 
+[tiefcars."0.2.0"]
+url = "https://packages.typst.org/preview/tiefcars-0.2.0.tar.gz"
+hash = "sha256-cWomBJaIKVi5k+QHQR8t3SGsTu8qYblciqM7exG8ZV4="
+typstDeps = []
+description = "An LCARS-inspired layouting system"
+license = [
+    "MIT",
+]
+
+[tiefcars."0.1.0"]
+url = "https://packages.typst.org/preview/tiefcars-0.1.0.tar.gz"
+hash = "sha256-q9NjXZUvoeuGhXNhjU/ieBWpTtLm3Vbi9DrPbpeBgDU="
+typstDeps = []
+description = "An LCARS-inspired layouting system"
+license = [
+    "MIT",
+]
+
 [tiefletter."0.1.3"]
 url = "https://packages.typst.org/preview/tiefletter-0.1.3.tar.gz"
 hash = "sha256-BZER3U5LIYvGdlk63Gi0Pylx2xhs9cTK29YXjm7HJ2Y="
@@ -24621,6 +27936,16 @@ license = [
 ]
 homepage = "https://github.com/sylvanfranklin/tinyset"
 
+[tiptoe."0.3.2"]
+url = "https://packages.typst.org/preview/tiptoe-0.3.2.tar.gz"
+hash = "sha256-IHCEpsHBo+HWzYOYOaXjmvQWz54gIqB0pY9Llbe6Sn4="
+typstDeps = []
+description = "Arrows and other marks for lines and paths"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/tiptoe"
+
 [tiptoe."0.3.1"]
 url = "https://packages.typst.org/preview/tiptoe-0.3.1.tar.gz"
 hash = "sha256-e1er8KpCnBYFzKiu39iLVOhQ2vW3KsIzrBZvtN9WcyQ="
@@ -24699,6 +28024,20 @@ license = [
     "MIT",
 ]
 
+[tntt."0.4.0"]
+url = "https://packages.typst.org/preview/tntt-0.4.0.tar.gz"
+hash = "sha256-xddFs47asAogO4qMDMxW77I817cGo0LBqUGxkefX5pY="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_3_0",
+]
+description = "Tntt is Not a Tex Thesis Template for Tsinghua university"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
 [tntt."0.3.4"]
 url = "https://packages.typst.org/preview/tntt-0.3.4.tar.gz"
 hash = "sha256-TZwGr69ghMVQXIebK6Uf5ahe0i6xg7MEoNMBUZcFW+s="
@@ -24795,6 +28134,78 @@ license = [
 ]
 homepage = "https://github.com/chillcicada/tntt"
 
+[to-stuff."0.3.1"]
+url = "https://packages.typst.org/preview/to-stuff-0.3.1.tar.gz"
+hash = "sha256-KojNXZxdZAXepx1qQE/4FUN2dP9BdSgYvbhugWlHrD8="
+typstDeps = []
+description = "Parse strings into typed lengths, alignments, colors, and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
+[to-stuff."0.3.0"]
+url = "https://packages.typst.org/preview/to-stuff-0.3.0.tar.gz"
+hash = "sha256-fuyFxzYLywKCsSlquGHe986Ke0DJkxWPVXBK7HNllJ8="
+typstDeps = []
+description = "Parse strings into typed lengths, alignments, colors, and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
+[to-stuff."0.2.1"]
+url = "https://packages.typst.org/preview/to-stuff-0.2.1.tar.gz"
+hash = "sha256-8WTPSkiCMDBGB7WbQK4CKOEiwJ/BzDdFIpyiweTIG5M="
+typstDeps = []
+description = "Parse strings into typed lengths, alignments, colors, and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
+[to-stuff."0.2.0"]
+url = "https://packages.typst.org/preview/to-stuff-0.2.0.tar.gz"
+hash = "sha256-shcjb0jUtVbrgsisYViQhHz2y36lCwTNRNVmSCrFMUs="
+typstDeps = []
+description = "Parse strings into typed lengths, alignments, colors, and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
+[to-stuff."0.1.0"]
+url = "https://packages.typst.org/preview/to-stuff-0.1.0.tar.gz"
+hash = "sha256-fWeC8YK7tsJePy9pQ9fiQcSm0F2wcGGynd/xIbSpmZQ="
+typstDeps = []
+description = "Parse strings into typed lengths, alignments, colors, and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
+[toffee-tufte."0.1.0"]
+url = "https://packages.typst.org/preview/toffee-tufte-0.1.0.tar.gz"
+hash = "sha256-WdZ/O39zj4niuZy8iyZNJEYsdGOayH/IInythJqyBZ0="
+typstDeps = [
+    "drafting_0_2_2",
+]
+description = "An opinionated Tufte-inspired template for scientific reports"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/jianweicheong/toffee-tufte"
+
+[tonguetoquill-usaf-memo."0.2.0"]
+url = "https://packages.typst.org/preview/tonguetoquill-usaf-memo-0.2.0.tar.gz"
+hash = "sha256-u6nxMw2KvKiFSXiXupwBuu3f2/kIluTsaMUlIXyH3jU="
+typstDeps = []
+description = "Typeset memos that are fully compliant with AFH 33-337 'The Tongue and Quill"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nibsbin/tonguetoquill-usaf-memo"
+
 [tonguetoquill-usaf-memo."0.1.0"]
 url = "https://packages.typst.org/preview/tonguetoquill-usaf-memo-0.1.0.tar.gz"
 hash = "sha256-ZUQ6RZfSbFDzDIP9JJ+uL0/t9GhKOKGzCOGA9HAqBDA="
@@ -25452,6 +28863,21 @@ license = [
 ]
 homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
 
+[touying-quick."0.3.0"]
+url = "https://packages.typst.org/preview/touying-quick-0.3.0.tar.gz"
+hash = "sha256-QT0PZ1bnWJEGczwxTVFEeZGJWZM6IMUMeDK0/9T5Fa0="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "theorion_0_4_0",
+    "touying_0_6_1",
+]
+description = "A quick-start template based on touying for academic reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/touying-quick.git"
+
 [touying-quick."0.2.1"]
 url = "https://packages.typst.org/preview/touying-quick-0.2.1.tar.gz"
 hash = "sha256-hNiiAXKpfd5JX4MKN9rf7HxA5MKUfqTQ5z2opV7w+VA="
@@ -25591,6 +29017,19 @@ license = [
 ]
 homepage = "https://github.com/tzhTaylor/touying-sjtu"
 
+[touying-simpres."0.1.0"]
+url = "https://packages.typst.org/preview/touying-simpres-0.1.0.tar.gz"
+hash = "sha256-7qM/g5d1/4i3gJ8oU8A5PMyu4+e5Nsk+DgyaA5y6xOM="
+typstDeps = [
+    "cetz_0_4_2",
+    "touying_0_6_1",
+]
+description = "Presentation template for education and business"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/thy0s/touying-simpres"
+
 [touying-unistra-pristine."1.4.2"]
 url = "https://packages.typst.org/preview/touying-unistra-pristine-1.4.2.tar.gz"
 hash = "sha256-EudAdb0VLoAgUUJX5Hwyfd/9xE3RG7NjSeqF2d+VRTg="
@@ -25687,6 +29126,20 @@ license = [
 ]
 homepage = "https://github.com/spidersouris/touying-unistra-pristine"
 
+[touying-wave-hhu."0.1.0"]
+url = "https://packages.typst.org/preview/touying-wave-hhu-0.1.0.tar.gz"
+hash = "sha256-AqUTvD1lD2ByEEsKZfTLEnNvKwSUFbqZM5iupS8BQ8E="
+typstDeps = [
+    "iconic-salmon-fa_1_1_0",
+    "showybox_2_0_4",
+    "touying_0_6_1",
+]
+description = "Touying Slide Theme for Hohai University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HPDell/touying-wave-hhu"
+
 [touying2video."0.1.0"]
 url = "https://packages.typst.org/preview/touying2video-0.1.0.tar.gz"
 hash = "sha256-GaQlk4gFwIx9u5hs4PAwEwbd6LcUhPaa+4fXvQcTlsc="
@@ -25707,6 +29160,19 @@ license = [
 ]
 homepage = "https://github.com/ToyHugs/toy-cv"
 
+[tracl."0.7.0"]
+url = "https://packages.typst.org/preview/tracl-0.7.0.tar.gz"
+hash = "sha256-UjlX2yW5x7YPv/dSR6+S9Ne0MBP45ZeLJ2sskBtaElg="
+typstDeps = [
+    "oxifmt_1_0_0",
+    "pergamon_0_5_0",
+]
+description = "Template for papers at *ACL conferences"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/coli-saar/tracl"
+
 [tracl."0.6.1"]
 url = "https://packages.typst.org/preview/tracl-0.6.1.tar.gz"
 hash = "sha256-YdVxUtfyTrXQxgMuMm1Vju/Oi4cCaf/xAPy/n7rOrYk="
@@ -25829,6 +29295,16 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/typst-tricorder"
 
+[trivial."0.1.0"]
+url = "https://packages.typst.org/preview/trivial-0.1.0.tar.gz"
+hash = "sha256-uCNl4PvQOTSsC63baZIGv++w60OIh2reOS1bhUOxB/w="
+typstDeps = []
+description = "Make typesetting theorems and proofs trivial"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mkorje/typst-trivial"
+
 [truthfy."0.6.0"]
 url = "https://packages.typst.org/preview/truthfy-0.6.0.tar.gz"
 hash = "sha256-pKDdJvrAIekPB+x6GWXrQDC6n20kqH5ayGriaIsHPUw="
@@ -25967,6 +29443,16 @@ license = [
 ]
 homepage = "https://github.com/jomaway/typst-teacher-templates"
 
+[ttuile."0.2.0"]
+url = "https://packages.typst.org/preview/ttuile-0.2.0.tar.gz"
+hash = "sha256-4azfRQfwDVhKAkrAnvpCfHWSHo93S1/2ynU87c1Wvyo="
+typstDeps = []
+description = "Students' lab reports at INSA Lyon, a french engineering school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vitto4/ttuile"
+
 [ttuile."0.1.1"]
 url = "https://packages.typst.org/preview/ttuile-0.1.1.tar.gz"
 hash = "sha256-FirvqBE2sky8DLxmlNFhS2lzvAm60gpaWvrakWBBspU="
@@ -26034,6 +29520,18 @@ license = [
     "MIT",
 ]
 
+[tufted."0.0.1"]
+url = "https://packages.typst.org/preview/tufted-0.0.1.tar.gz"
+hash = "sha256-W+a4ylO6SYFD/URbi2swC3Gaw2XZaSyRq10aMbboYE4="
+typstDeps = [
+    "lilaq_0_5_0",
+]
+description = "Responsive web layout with wide margins, elegant sidenotes, and restrained typography"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vsheg/tufted"
+
 [tuhi-alumni-vuw."0.1.0"]
 url = "https://packages.typst.org/preview/tuhi-alumni-vuw-0.1.0.tar.gz"
 hash = "sha256-A0cU3Bjzx61gviGXmH2XyJsr7xs/nX4zXeMboQsfJrI="
@@ -26086,17 +29584,6 @@ license = [
 ]
 homepage = "https://github.com/vuw-scps/tuhi-course-poster-vuw"
 
-[tuhi-course-poster-vuw."0.1.0"]
-url = "https://packages.typst.org/preview/tuhi-course-poster-vuw-0.1.0.tar.gz"
-hash = "sha256-jZgfl6JLIHdth+kQcsuEfgWZb4wfRSURgJ0dhuj78Nw="
-typstDeps = [
-    "codetastic_0_1_0",
-]
-description = "A poster template for VUW course descriptions"
-license = [
-    "MPL-2.0",
-]
-
 [tuhi-exam-vuw."0.2.0"]
 url = "https://packages.typst.org/preview/tuhi-exam-vuw-0.2.0.tar.gz"
 hash = "sha256-TPg4LdVGUFlz+vnM3wh05Ck3eavjSOzZ+YCPqVtf0AU="
@@ -26370,7 +29857,17 @@ homepage = "https://github.com/remigerme/typst-polytechnique"
 url = "https://packages.typst.org/preview/typographix-polytechnique-reports-0.1.2.tar.gz"
 hash = "sha256-9gx84t5v1iA0kSbLdS4xl9HQkuH8BWENoYPoDXOtNdM="
 typstDeps = []
-description = "A report template for Polytechnique students (from TypographiX"
+description = "A report template for Polytechnique students (from TypographiX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/remigerme/typst-polytechnique"
+
+[typographix-polytechnique-slides."0.2.0"]
+url = "https://packages.typst.org/preview/typographix-polytechnique-slides-0.2.0.tar.gz"
+hash = "sha256-RWGZ3olUs/NU11vQ6sBJwfPz9XRlzYSMIcNwrvlFJlo="
+typstDeps = []
+description = "A presentation slide template for Polytechnique students (from TypographiX"
 license = [
     "MIT",
 ]
@@ -26396,6 +29893,22 @@ license = [
 ]
 homepage = "https://github.com/TeddyHuang-00/typpuccino"
 
+[typsidian."0.0.1"]
+url = "https://packages.typst.org/preview/typsidian-0.0.1.tar.gz"
+hash = "sha256-TyRIPmy09EkL0PByHcQqX5/kDKDHhfh96Vl0xolxq04="
+typstDeps = [
+    "fontawesome_0_6_0",
+    "glossarium_0_5_9",
+    "itemize_0_1_2",
+    "showybox_2_0_4",
+    "zebraw_0_5_5",
+]
+description = "Modern note-taking, outlining, and knowledge management"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/k0src/Typsidian"
+
 [typsite."0.1.0"]
 url = "https://packages.typst.org/preview/typsite-0.1.0.tar.gz"
 hash = "sha256-q0M53Wp7BiJ60lvSSw9+f4qRSx+t7S+ma2cXuv++qiI="
@@ -26406,6 +29919,18 @@ license = [
 ]
 homepage = "https://github.com/Glomzzz/typsite"
 
+[typsium."0.3.1"]
+url = "https://packages.typst.org/preview/typsium-0.3.1.tar.gz"
+hash = "sha256-c34UIgODS9YpRwbOA4vVSGWIZ8p9asIvwsAJOEBeynU="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Typeset chemical formulas and reactions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/typsium"
+
 [typsium."0.3.0"]
 url = "https://packages.typst.org/preview/typsium-0.3.0.tar.gz"
 hash = "sha256-xIjBM7z34QJ8iTbc5LldXBkyee4r/Nie1hHy7A50b4s="
@@ -26497,6 +30022,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-iso-7010"
 
+[typslides."1.2.8"]
+url = "https://packages.typst.org/preview/typslides-1.2.8.tar.gz"
+hash = "sha256-qlnYMRuwSDcwgQHCmD/SJJYWNWttmumqwt45OLGdKXs="
+typstDeps = []
+description = "Minimalistic Typst slides"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/manjavacas/typslides"
+
 [typslides."1.2.6"]
 url = "https://packages.typst.org/preview/typslides-1.2.6.tar.gz"
 hash = "sha256-LHN2Fp1S+X1hw+GkICTaGRRCeOZfWBuakzkDZBvvFRY="
@@ -26567,6 +30102,86 @@ license = [
 ]
 homepage = "https://github.com/manjavacas/typslides"
 
+[typsy."0.2.0"]
+url = "https://packages.typst.org/preview/typsy-0.2.0.tar.gz"
+hash = "sha256-/8KOodI0vfunokhfnYICUU/vu9KrM4qXNJTEbKUGeuI="
+typstDeps = []
+description = "Classes/structs, pattern matching, safe counters... and more! Your one-stop library for programming tools not already in core Typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/typsy"
+
+[typsy."0.1.0"]
+url = "https://packages.typst.org/preview/typsy-0.1.0.tar.gz"
+hash = "sha256-PvbyDqWnSzN0/xmgkHTkivv3PScZKNb7JMMLzIzcAJE="
+typstDeps = []
+description = "Classes/structs, pattern matching, safe counters... and more! Your one-stop library for programming tools not already in core Typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/typsy"
+
+[typxidian."0.1.3"]
+url = "https://packages.typst.org/preview/typxidian-0.1.3.tar.gz"
+hash = "sha256-3CfbtU0vMdN2zV50y6UdtF4XVGklmXirdw1gqDIcDA0="
+typstDeps = [
+    "booktabs_0_0_4",
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "decasify_0_10_1",
+    "fontawesome_0_6_0",
+    "headcount_0_1_0",
+    "plotsy-3d_0_2_1",
+    "subpar_0_2_2",
+    "wrap-it_0_1_1",
+]
+description = "Modern note-taking, thesis and academic reports inspried by Obsidian"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/angelonazzaro/typxidian"
+
+[typxidian."0.1.2"]
+url = "https://packages.typst.org/preview/typxidian-0.1.2.tar.gz"
+hash = "sha256-iEljRTkOSvVLLjUE5BbdlC/bSxT0bnAnCUDNCQBzsOA="
+typstDeps = [
+    "booktabs_0_0_4",
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "decasify_0_10_1",
+    "fontawesome_0_6_0",
+    "headcount_0_1_0",
+    "plotsy-3d_0_2_1",
+    "subpar_0_2_2",
+    "wrap-it_0_1_1",
+]
+description = "Modern note-taking, thesis and academic reports inspried by Obsidian"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/angelonazzaro/typxidian"
+
+[typxidian."0.1.1"]
+url = "https://packages.typst.org/preview/typxidian-0.1.1.tar.gz"
+hash = "sha256-9+FZ3Ef1Y0lEl35C+RP5ZUkX3c8UR4cAGyuFYxMA+U0="
+typstDeps = [
+    "booktabs_0_0_4",
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "decasify_0_10_1",
+    "fontawesome_0_6_0",
+    "headcount_0_1_0",
+    "plotsy-3d_0_2_1",
+    "subpar_0_2_2",
+    "wrap-it_0_1_1",
+]
+description = "Modern note-taking, thesis and academic reports inspried by Obsidian"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/angelonazzaro/typxidian"
+
 [ucpc-solutions."0.1.1"]
 url = "https://packages.typst.org/preview/ucpc-solutions-0.1.1.tar.gz"
 hash = "sha256-7zHpbpKm0aUQ2UeOqUMG4ZayEmcHG9bYi6+5elZHaXk="
@@ -26587,6 +30202,19 @@ license = [
 ]
 homepage = "https://github.com/ShapeLayer/ucpc-solutions__typst"
 
+[ucph-nielsine-touying."0.1.2"]
+url = "https://packages.typst.org/preview/ucph-nielsine-touying-0.1.2.tar.gz"
+hash = "sha256-ElidoO/ZHhj1Qr/QT5omgPB+FMYN1d81UzY0mBz7Ok8="
+typstDeps = [
+    "theorion_0_4_1",
+    "touying_0_6_1",
+]
+description = "Slide template built on Touying for the University of Copenhagen"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jorgenhost/ucph-nielsine-touying"
+
 [ucph-nielsine-touying."0.1.1"]
 url = "https://packages.typst.org/preview/ucph-nielsine-touying-0.1.1.tar.gz"
 hash = "sha256-WkQME/KmiF9QlBoKmJWX/NEys+sM583sPEoP7qsYYRQ="
@@ -26612,6 +30240,22 @@ license = [
 ]
 homepage = "https://github.com/jorgenhost/ucph-nielsine-touying"
 
+[ufscholar."0.2.0"]
+url = "https://packages.typst.org/preview/ufscholar-0.2.0.tar.gz"
+hash = "sha256-LqPG8m7gsKNC0AfXXy2ahd/6yxPhLPdIKgsDtks57ng="
+typstDeps = [
+    "glossarium_0_5_9",
+    "hydra_0_6_2",
+    "icu-datetime_0_2_0",
+    "linguify_0_4_2",
+    "unify_0_7_1",
+]
+description = "ABNT-compliant thesis and dissertations for works at UFSC"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MarkV43/ufscholar"
+
 [umbra."0.1.1"]
 url = "https://packages.typst.org/preview/umbra-0.1.1.tar.gz"
 hash = "sha256-jWwsmOcVIPdlYkTHHCkViz4NqPM8KjqfHnQUQZxgiPQ="
@@ -26666,6 +30310,17 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[unichar."0.3.1"]
+url = "https://packages.typst.org/preview/unichar-0.3.1.tar.gz"
+hash = "sha256-34g4nQlpWFmYnHFzEGS4sDjrYPS50Z+2xisnkn+Sz18="
+typstDeps = []
+description = "A partial port of the Unicode Character Database"
+license = [
+    "MIT",
+    "Unicode-3.0",
+]
+homepage = "https://github.com/MDLC01/unichar"
+
 [unichar."0.3.0"]
 url = "https://packages.typst.org/preview/unichar-0.3.0.tar.gz"
 hash = "sha256-hI7KvLVatUBi+HevKT5C+Z84V3XP/wK/fPKUPrNmyDM="
@@ -26887,6 +30542,31 @@ license = [
 ]
 homepage = "https://github.com/chosertech/HIT-Thesis-Typst"
 
+[universal-jlu-thesis."0.1.7"]
+url = "https://packages.typst.org/preview/universal-jlu-thesis-0.1.7.tar.gz"
+hash = "sha256-xu0N3BbfqMt4Y+pf0TfoBmRI0m0qMOqsTPHUlcWn/FQ="
+typstDeps = [
+    "cuti_0_3_0",
+]
+description = "吉林大学毕业设计论文模板 | Universal Jilin University Thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/islatri/universal-jlu-thesis"
+
+[unofficial-cityu-phd-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/unofficial-cityu-phd-thesis-1.0.0.tar.gz"
+hash = "sha256-KXkCStuhPf5ZuWr4s//mpmjPMA0ftXUE1w5KOMdVNWw="
+typstDeps = [
+    "i-figured_0_2_4",
+    "lovelace_0_3_0",
+]
+description = "Typst template for PhD thesis of City University of Hong Kong"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lucas-Wye/typst-CityUHK-thesis"
+
 [unofficial-cityuhk-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/unofficial-cityuhk-thesis-0.1.0.tar.gz"
 hash = "sha256-wC73F94RMGrq2iKnCTMJfhZkKctHQOiJf1KAT5DjUR4="
@@ -26899,6 +30579,38 @@ license = [
 ]
 homepage = "https://github.com/bowentan/unofficial-cityuhk-thesis"
 
+[unofficial-fhict-document-template."1.2.1"]
+url = "https://packages.typst.org/preview/unofficial-fhict-document-template-1.2.1.tar.gz"
+hash = "sha256-DheR1h7nBjWV6AieSv4KBbgae8Qc7F9L4lrxwIeAyLE="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "glossarium_0_5_9",
+    "hydra_0_6_2",
+    "in-dexter_0_7_2",
+]
+description = "This is a document template for creating professional-looking documents with Typst, tailored for FHICT (Fontys Hogeschool ICT"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomVer99/FHICT-typst-template"
+
+[unofficial-fhict-document-template."1.2.0"]
+url = "https://packages.typst.org/preview/unofficial-fhict-document-template-1.2.0.tar.gz"
+hash = "sha256-t9rPJp8wr8jSQ599B/OKjt3MQlkVh+R2jD07F0iJUpE="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "glossarium_0_5_9",
+    "hydra_0_6_2",
+    "in-dexter_0_7_2",
+]
+description = "This is a document template for creating professional-looking documents with Typst, tailored for FHICT (Fontys Hogeschool ICT"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomVer99/FHICT-typst-template"
+
 [unofficial-fhict-document-template."1.1.3"]
 url = "https://packages.typst.org/preview/unofficial-fhict-document-template-1.1.3.tar.gz"
 hash = "sha256-QMVNRywcGXL/YcD47I0HSPZiRcW6XT5SwGDvgHwR9es="
@@ -27062,6 +30774,19 @@ license = [
 ]
 homepage = "https://github.com/TomVer99/Fontys-paper-template"
 
+[unofficial-hka-thesis."1.0.2"]
+url = "https://packages.typst.org/preview/unofficial-hka-thesis-1.0.2.tar.gz"
+hash = "sha256-l69PBc2lAtkRH2lix/Yzi86j4CgJ7oJkdd3eoDJENRU="
+typstDeps = [
+    "acrostiche_0_6_0",
+    "glossarium_0_5_9",
+]
+description = "Unofficial thesis template used at the University of Applied Sciences Karlsruhe (Hochschule Karlsruhe / HKA) at the faculty of Computer Science"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AnsgarLichter/unofficial-hka-thesis"
+
 [unofficial-hka-thesis."1.0.1"]
 url = "https://packages.typst.org/preview/unofficial-hka-thesis-1.0.1.tar.gz"
 hash = "sha256-XLHqe1WvosoePU30Obp38Y5tQ36kAVgrHRxoyQo72qI="
@@ -27209,6 +30934,26 @@ license = [
 ]
 homepage = "https://github.com/nikkelo/unofficial-ukim-thesis"
 
+[unofficial-ulb-report."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-ulb-report-0.1.0.tar.gz"
+hash = "sha256-wyCS/gRUyLr53gN86isS/aeLFyanCFRr4K2IEsYRxII="
+typstDeps = []
+description = "Unofficial template for reports at the Ecole Polytechnique de Bruxelles (ULB"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Pipcount/template-polytech-ulb"
+
+[unofficial-uo-dissertation-2024."1.0.0"]
+url = "https://packages.typst.org/preview/unofficial-uo-dissertation-2024-1.0.0.tar.gz"
+hash = "sha256-vh3sZ/psWsCIezc2xJNqzfMintLjXKzM3nIqh7nmmxo="
+typstDeps = []
+description = "Unofficial University of Oregon Doctoral Dissertation template, following the 2023 UO Graduate School Style Manual requirements and 2024 UO official Word prefatory template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pamitabh/uo-dissertation-2024"
+
 [untypsignia."0.1.1"]
 url = "https://packages.typst.org/preview/untypsignia-0.1.1.tar.gz"
 hash = "sha256-skdLt8VjBpWG4eWHArBgPnAxOPcknFrYHCNw7aeiBOE="
@@ -27522,6 +31267,20 @@ license = [
 ]
 homepage = "https://github.com/zyf722/typst-tabler-icons"
 
+[utfpr-tcc-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/utfpr-tcc-unofficial-0.1.0.tar.gz"
+hash = "sha256-YegMwBYRUvI2UoaqAUHVZuP9f9UXqxbDcTEnJjJWhLw="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "linguify_0_4_2",
+]
+description = "Unofficial UTFPR undergraduate thesis (TCC) template following ABNT standards"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/Thales3006/utfpr-tcc-unofficial"
+
 [utype-neuies-reports."1.2.0"]
 url = "https://packages.typst.org/preview/utype-neuies-reports-1.2.0.tar.gz"
 hash = "sha256-zvz+mkwc2vgai0+LWbLD+j9/RNGW2iGph0qgZTrVV0M="
@@ -27658,6 +31417,18 @@ license = [
 ]
 homepage = "https://github.com/sardorml/vantage-typst"
 
+[vartable."0.2.3"]
+url = "https://packages.typst.org/preview/vartable-0.2.3.tar.gz"
+hash = "sha256-ywR3RoomMM2YTwZsQOLetX1g5VzZGdlj+27pBV+wTpo="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A simple package to make variation table"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Le-foucheur/Typst-VarTable"
+
 [vartable."0.2.2"]
 url = "https://packages.typst.org/preview/vartable-0.2.2.tar.gz"
 hash = "sha256-suByQvM/FxOSZv50ww7+NOviuxXsqLEatJeWqrv3xcY="
@@ -27772,6 +31543,16 @@ license = [
 ]
 homepage = "https://github.com/elegaanz/vercanard"
 
+[versatile-apa."7.1.5"]
+url = "https://packages.typst.org/preview/versatile-apa-7.1.5.tar.gz"
+hash = "sha256-Jtw/+oj4ke7vshv09W8T8wPmLHBBtJGOdXsHZAV2XaE="
+typstDeps = []
+description = "Comprehensive APA 7th Edition Style Template for Typst, suitable for both student and professional papers"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/jassielof/typst-templates"
+
 [versatile-apa."7.1.4"]
 url = "https://packages.typst.org/preview/versatile-apa-7.1.4.tar.gz"
 hash = "sha256-Je3xSXgoaRqALJa+9n7nO5sszNnzI2scohZTQEWY4kE="
@@ -27931,6 +31712,19 @@ license = [
 ]
 homepage = "https://github.com/npikall/vienna-tech.git"
 
+[vintage-fiit-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/vintage-fiit-thesis-1.0.0.tar.gz"
+hash = "sha256-b0IhuLRLLQjqVtnsGMCAiae/64wU7u5BWo7gpTzzPdQ="
+typstDeps = [
+    "hydra_0_6_2",
+    "muchpdf_0_1_1",
+]
+description = "Bachelor's or master's thesis at Faculty of Informatics and Information Technologies (FIIT), STU"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/sasetz/fiit_template"
+
 [vlna."0.1.1"]
 url = "https://packages.typst.org/preview/vlna-0.1.1.tar.gz"
 hash = "sha256-g26sPFG6Jb92aI657KAW1sbgaCZzKqUMiCqvha1CdcU="
@@ -27951,6 +31745,19 @@ license = [
 ]
 homepage = "https://github.com/ShinoYumi/typst-vlna/"
 
+[volt-internship-ensea."0.2.0"]
+url = "https://packages.typst.org/preview/volt-internship-ensea-0.2.0.tar.gz"
+hash = "sha256-ClXVMqej/2T9b54TUzRON1oiums6B/BQHLCLgxMxz94="
+typstDeps = [
+    "glossy_0_8_0",
+    "hydra_0_6_2",
+]
+description = "Unofficial template for internship reports at ENSEA, a French engineering school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dawod-G/ENSEA_Typst-Template"
+
 [volt-internship-ensea."0.1.2"]
 url = "https://packages.typst.org/preview/volt-internship-ensea-0.1.2.tar.gz"
 hash = "sha256-+i0DVS/3DG4ds6sutcMcO6IPiHgwfh2kMKaVns+irfE="
@@ -27990,6 +31797,16 @@ license = [
 ]
 homepage = "https://github.com/Dawod-G/ENSEA_Typst-Template"
 
+[volt-lab-ensea."0.1.1"]
+url = "https://packages.typst.org/preview/volt-lab-ensea-0.1.1.tar.gz"
+hash = "sha256-GxUQJ7T8rH32v7kFnFQLSRs8wPpHemeFAJkwqCjZlK4="
+typstDeps = []
+description = "Unofficial template for lab reports at ENSEA, a French engineering school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dawod-G/ENSEA_Typst-Template"
+
 [volt-lab-ensea."0.1.0"]
 url = "https://packages.typst.org/preview/volt-lab-ensea-0.1.0.tar.gz"
 hash = "sha256-WlKSxCRZJwuUoC6M9PJdJeNaWKYCy7lrqcEdh2YksBg="
@@ -28020,6 +31837,16 @@ license = [
 ]
 homepage = "https://github.com/vonsim/typst-package"
 
+[voronay."0.1.0"]
+url = "https://packages.typst.org/preview/voronay-0.1.0.tar.gz"
+hash = "sha256-XVb6PqHFb540krt/WKq1wVrCX1hm5SUcqKH+DHArtE0="
+typstDeps = []
+description = "A Typst library for Delaunay triangulations and Voronoi diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lieunoir/typst-voronay"
+
 [wavy."0.1.3"]
 url = "https://packages.typst.org/preview/wavy-0.1.3.tar.gz"
 hash = "sha256-iLh9y+2tL8G2RKQ7thYYfa9wyKWZR543JoIMbzqo2tA="
@@ -28198,6 +32025,16 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[wordc."0.1.0"]
+url = "https://packages.typst.org/preview/wordc-0.1.0.tar.gz"
+hash = "sha256-9s1bk/gwK81gdiRKgPeKj6o2D69poUAfSUZ7sd4RMjA="
+typstDeps = []
+description = "Create aesthetic vocabulary and synonym cards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MicDZ/typst-wordc"
+
 [wordometer."0.1.5"]
 url = "https://packages.typst.org/preview/wordometer-0.1.5.tar.gz"
 hash = "sha256-8641l2B26RMq4aNzNnFHjJeTzqH0JD/utjOHnn81RS8="
@@ -28490,6 +32327,16 @@ license = [
 ]
 homepage = "https://github.com/wedipe/yinsh-for-typst"
 
+[ytableausp."0.1.0"]
+url = "https://packages.typst.org/preview/ytableausp-0.1.0.tar.gz"
+hash = "sha256-AKvGAwC1I6k2QFuWJsq0K818/KG/r6IEQgXGsTqaz2M="
+typstDeps = []
+description = "You can make Young Tableaux"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Riley719/ytableausp"
+
 [yuan-resume."0.1.0"]
 url = "https://packages.typst.org/preview/yuan-resume-0.1.0.tar.gz"
 hash = "sha256-FWEsms0v6M7+T+YiwcINVybnJj53FSYeQpfdz+E4NrQ="
@@ -28560,6 +32407,26 @@ license = [
 ]
 homepage = "https://github.com/l0uisgrange/zap"
 
+[zebraw."0.6.1"]
+url = "https://packages.typst.org/preview/zebraw-0.6.1.tar.gz"
+hash = "sha256-zixd/XpbcsmSQQjc0dIsivNAOWUWCh+KqB4usGvAeLg="
+typstDeps = []
+description = "A lightweight and fast package for displaying code blocks with line numbers or highlighting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-zebraw"
+
+[zebraw."0.6.0"]
+url = "https://packages.typst.org/preview/zebraw-0.6.0.tar.gz"
+hash = "sha256-hjEQko3FPJ+HhPuOBEl/V6Qc3MLvAB2NSq9QeP1nZ3E="
+typstDeps = []
+description = "A lightweight and fast package for displaying code blocks with line numbers or highlighting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-zebraw"
+
 [zebraw."0.5.5"]
 url = "https://packages.typst.org/preview/zebraw-0.5.5.tar.gz"
 hash = "sha256-9ippw6VBeXhNHD4WnvPX4HlcraLyGrx8u3Cd6T0lGB0="
@@ -28746,6 +32613,26 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-zebraw"
 
+[zen-utbm-report."0.1.0"]
+url = "https://packages.typst.org/preview/zen-utbm-report-0.1.0.tar.gz"
+hash = "sha256-0uA9IuafpIbUvAkpLmfIbnie2eTh0V7GGfnas15Y42Y="
+typstDeps = []
+description = "Minimalist & customizable for submitting UTBM's reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/langonne/zen-utbm-report"
+
+[zen-zine."0.2.1"]
+url = "https://packages.typst.org/preview/zen-zine-0.2.1.tar.gz"
+hash = "sha256-gUDurcALP9Yv3AvqhYJ2tsjfDrc2w6ObjxjvvSRx6ww="
+typstDeps = []
+description = "Excellently type-set a fun little zine"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tomeichlersmith/zen-zine"
+
 [zen-zine."0.2.0"]
 url = "https://packages.typst.org/preview/zen-zine-0.2.0.tar.gz"
 hash = "sha256-oSD3i9zaH4zHOm1xwCnhwRDbYfWUqBQYEe1147Vm/FM="
@@ -28846,6 +32733,18 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/zero"
 
+[zh-format."0.1.0"]
+url = "https://packages.typst.org/preview/zh-format-0.1.0.tar.gz"
+hash = "sha256-OydCb8cQsUjj1GBpbB57pmNnkCWusm0JbJL9Ifl4kws="
+typstDeps = [
+    "zh-kit_0_1_0",
+]
+description = "更好的Typst中文文本格式包（粗体、斜体、下划线）。A Typst package for better Chinese text formatting (bold, italic, underline"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KercyDing/zh-format"
+
 [zh-kit."0.1.0"]
 url = "https://packages.typst.org/preview/zh-kit-0.1.0.tar.gz"
 hash = "sha256-bP6KWHpN5vnqNrRzu2QPJyDO7xr3oAzJilBUv9TKWc8="
