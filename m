From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: Update typst packages from typst universe 08/09/2026
Date: Sun, 09 Aug 2026 23:44:59 +0000
Message-ID: <550945.patch.fafb923effaa@nixpkgs.nixlore.dev>
In-Reply-To: <550945@nixpkgs.nixlore.dev>
References: <550945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550945/commits/fafb923effaa4fc422420fc9ac54fb9171155af4
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typst/typst-packages-from-universe.toml   | 377 ++++++++++++++++++
 1 file changed, 377 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 690835a2b64a..8b282ab01a86 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -1888,6 +1888,20 @@ license = [
 ]
 homepage = "https://codeberg.org/gasche/approximate-acmsmall-typst-template"
 
+[appunti."0.1.0"]
+url = "https://packages.typst.org/preview/appunti-0.1.0.tar.gz"
+hash = "sha256-ZTZjnmh82tAnw9+Lt7gFfHxUyaDsD3QD8Q6kPoxoUlI="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "hydra_0_6_3",
+    "theorion_0_6_0",
+]
+description = "Lecture notes with theorem environments, algorithms and a customizable color theme"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/evaevangelisti/appunti"
+
 [arborly."0.3.3"]
 url = "https://packages.typst.org/preview/arborly-0.3.3.tar.gz"
 hash = "sha256-/zBYHcjZ9l9UbwY+kkqSY5jD6FiLiTC19d1cVQX0eAM="
@@ -2287,6 +2301,15 @@ license = [
 ]
 homepage = "https://github.com/manemajef/typst-auto-lang"
 
+[auto-bihua."0.2.0"]
+url = "https://packages.typst.org/preview/auto-bihua-0.2.0.tar.gz"
+hash = "sha256-TJNtgRC8mmfaPOt9e+RPOTToBVLmk4pc2uB1h3qnypc="
+typstDeps = []
+description = "Stroke count, stroke order, and stroke-based sort for Chinese characters"
+license = [
+    "MIT",
+]
+
 [auto-bihua."0.1.0"]
 url = "https://packages.typst.org/preview/auto-bihua-0.1.0.tar.gz"
 hash = "sha256-0r29S4af1939qQP1kBIK3TzghKHAUo8RO859IfbXQNs="
@@ -3500,6 +3523,16 @@ license = [
     "MIT",
 ]
 
+[bht-thesis-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/bht-thesis-unofficial-0.1.0.tar.gz"
+hash = "sha256-bDLUUgxiQRN0Rhp25ago5nsW0DL1xr0yyxNhJssQXYs="
+typstDeps = []
+description = "An unofficial thesis template for Bachelor's and Master's theses at Berliner Hochschule für Technik (BHT"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/timontrettin/bht-thesis-template-typst"
+
 [biaoge."0.1.1"]
 url = "https://packages.typst.org/preview/biaoge-0.1.1.tar.gz"
 hash = "sha256-dVPjDvCoUQCU6UzqHTVYu80ndyN63EYxoBeMjZT6ynU="
@@ -4519,6 +4552,16 @@ license = [
 ]
 homepage = "https://github.com/brebarra/breezy-report"
 
+[briefs."0.4.0"]
+url = "https://packages.typst.org/preview/briefs-0.4.0.tar.gz"
+hash = "sha256-oVkHaE3Oux5AhEVB5PXahQ/+1M0/YIIGOr3rrbvrgZw="
+typstDeps = []
+description = "A simple template for letters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tndrle/briefs"
+
 [briefs."0.3.0"]
 url = "https://packages.typst.org/preview/briefs-0.3.0.tar.gz"
 hash = "sha256-KwcoVABAl6yLHCyEtqeOYIOm/dEKcrbwkDQbpbGXHXQ="
@@ -5901,6 +5944,16 @@ license = [
 ]
 homepage = "https://github.com/johannes-wolf/cetz-venn"
 
+[chalks."0.1.0"]
+url = "https://packages.typst.org/preview/chalks-0.1.0.tar.gz"
+hash = "sha256-mvSdqNvUDuFUBz3SH3KGlRfZsP9F1GNAYbYK56V2bRs="
+typstDeps = []
+description = "Draw hand-sketched figures and annotations in pencil or chalk"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/chalks"
+
 [charged-ieee."0.1.4"]
 url = "https://packages.typst.org/preview/charged-ieee-0.1.4.tar.gz"
 hash = "sha256-sMm8mundrBeSU/FiFOvA/4Uu2S0vYRdpFO+vbudkf+A="
@@ -9191,6 +9244,23 @@ license = [
 ]
 homepage = "https://github.com/sitandr/conchord"
 
+[concise-history."0.1.0"]
+url = "https://packages.typst.org/preview/concise-history-0.1.0.tar.gz"
+hash = "sha256-myOOR9Mi2aDX40q8/YNg1kdQtTISih6+d/OxDI8U5ys="
+typstDeps = [
+    "hydra_0_6_3",
+    "i-figured_0_2_4",
+    "numbly_0_1_0",
+    "ornamentalyst_0_1_0",
+    "outrageous_0_4_1",
+    "pointless-size_0_1_2",
+]
+description = "Typeset Chinese humanities books in A Concise History’s style"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/RivuletCedar/concise-history-template"
+
 [conforming-uio-master."1.0.1"]
 url = "https://packages.typst.org/preview/conforming-uio-master-1.0.1.tar.gz"
 hash = "sha256-N961t4LRbozz5HRODhgqfz0C2Jj99c4SWTdz1AjdFow="
@@ -9230,6 +9300,16 @@ license = [
 ]
 homepage = "https://github.com/ODAncona/confusion-matrix"
 
+[conic-toan."0.3.2"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.2.tar.gz"
+hash = "sha256-cbYqa8bUsPq6pOBToXK9A8iCWoUO2nxBuXa/eEHeup4="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
 [conic-toan."0.3.1"]
 url = "https://packages.typst.org/preview/conic-toan-0.3.1.tar.gz"
 hash = "sha256-pi31drWUlWD0uK7dlROv9X6nuAgx0bql1is8BD8txJ4="
@@ -10822,6 +10902,15 @@ license = [
 ]
 homepage = "https://github.com/0rphee/derive-it"
 
+[desk-tagger."0.1.0"]
+url = "https://packages.typst.org/preview/desk-tagger-0.1.0.tar.gz"
+hash = "sha256-Gb8Kk2ql49SZ2aBXpEpaJX4s5mcq5Epu7Quxtjzdj+s="
+typstDeps = []
+description = "Create desk name tags for students or attendants"
+license = [
+    "MIT-0",
+]
+
 [dhbw-oderso."2.3.0"]
 url = "https://packages.typst.org/preview/dhbw-oderso-2.3.0.tar.gz"
 hash = "sha256-gCyXWsz7Yzmh5I2poE/KMtS0G3IiKx6AQWTP1H18Pt8="
@@ -11334,6 +11423,16 @@ license = [
 ]
 homepage = "https://github.com/stochastical/distro"
 
+[ditto."0.1.0"]
+url = "https://packages.typst.org/preview/ditto-0.1.0.tar.gz"
+hash = "sha256-jO+GIbbGNE7lqkustri2Tmy/ZMKABC7fpy5PNQ8Mzag="
+typstDeps = []
+description = "Reusable components for math worksheets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ZaneH/ditto"
+
 [diverential."0.3.0"]
 url = "https://packages.typst.org/preview/diverential-0.3.0.tar.gz"
 hash = "sha256-Z/AT1EQLvok2R1oevMeIbM6iUPXNqe28aPYxIOJVjvc="
@@ -15290,6 +15389,16 @@ license = [
 ]
 homepage = "https://github.com/Freezy727/freeCV"
 
+[fretwork."0.1.0"]
+url = "https://packages.typst.org/preview/fretwork-0.1.0.tar.gz"
+hash = "sha256-MbaLrlJnFLWrBpII1/LVInda6gVL0AB96zAPNzblc+o="
+typstDeps = []
+description = "Publication-quality guitar tablature: rhythm stems, technique symbols and ASCII tab import"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://github.com/snaggen/fretwork"
+
 [friendly-polylux."0.1.0"]
 url = "https://packages.typst.org/preview/friendly-polylux-0.1.0.tar.gz"
 hash = "sha256-mgOwl7b2nkmvW5dtDpuoZih1AAWqgCB5S1QRcevtftU="
@@ -21953,6 +22062,16 @@ license = [
 ]
 homepage = "https://git.kb28.ch/HEL/jumble"
 
+[jurlstify."0.3.1"]
+url = "https://packages.typst.org/preview/jurlstify-0.3.1.tar.gz"
+hash = "sha256-lCPNyorjDAEjswo0JnT4NWiQs1gMeW6HEpgboO6LEiw="
+typstDeps = []
+description = "URL typesetting with line-break opportunities, inspired by LaTeX's url package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-jurlstify"
+
 [jurlstify."0.3.0"]
 url = "https://packages.typst.org/preview/jurlstify-0.3.0.tar.gz"
 hash = "sha256-meOakB7lrOcv8Kjjk0z+08kxepKdLyQlASNhHZ0yJ5s="
@@ -23574,6 +23693,17 @@ license = [
 ]
 homepage = "https://github.com/HellOwhatAs/linedx2-sjtu"
 
+[ling."0.1.0"]
+url = "https://packages.typst.org/preview/ling-0.1.0.tar.gz"
+hash = "sha256-lCply8bWrM+6l+IYAfFoZoLNTR6GLLroltywe6TbG/Y="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Korean-first technical presentations powered by Touying"
+license = [
+    "MIT-0",
+]
+
 [lingotree."1.0.0"]
 url = "https://packages.typst.org/preview/lingotree-1.0.0.tar.gz"
 hash = "sha256-4y7QptYL3dM4Za4/Iv35X1Ofavyf0QC211a8gRaMHUU="
@@ -25108,6 +25238,18 @@ license = [
 ]
 homepage = "https://github.com/34j/typst-cetz-mechanical-system"
 
+[medieval-resume."0.1.0"]
+url = "https://packages.typst.org/preview/medieval-resume-0.1.0.tar.gz"
+hash = "sha256-Qfzr7Bti8xEv+0MRwlBa9xIXFsJB+H216JwLqHBRqIU="
+typstDeps = [
+    "icu-datetime_0_2_2",
+]
+description = "Simple resume/CV class based on yuan-resume, with a minimalist and classic look"
+license = [
+    "MIT",
+]
+homepage = "https://git.filmroellchen.eu/filmroellchen/medieval-resume"
+
 [melt."0.2.0"]
 url = "https://packages.typst.org/preview/melt-0.2.0.tar.gz"
 hash = "sha256-xoC5D0zz4H05+B6UXIyCBgrp7O5vyU13mNYT6y6Qe7o="
@@ -25246,6 +25388,17 @@ license = [
 ]
 homepage = "https://github.com/bernsteining/mercator/"
 
+[meridian-cv."0.1.0"]
+url = "https://packages.typst.org/preview/meridian-cv-0.1.0.tar.gz"
+hash = "sha256-FauVYgSMJL0uiOdpKoMlaVf/KJ9WLCzSLuWDbLXiCpA="
+typstDeps = []
+description = "Serif CV with a flush-right masthead and mirrored axis"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/davidculemann/typst-templates"
+
 [merman."0.1.0"]
 url = "https://packages.typst.org/preview/merman-0.1.0.tar.gz"
 hash = "sha256-NR7ElPGfLkLHlURHtNhzWkBftDSkqDtPnwiVl5fCENc="
@@ -29417,6 +29570,22 @@ license = [
 ]
 homepage = "https://github.com/Universitaet-Bremen/typst-template-slides"
 
+[molchemist."0.1.4"]
+url = "https://packages.typst.org/preview/molchemist-0.1.4.tar.gz"
+hash = "sha256-bq8+Y3+t4A5mnGSlO7/suMNm71+CLM5OWXVjGB6ciA4="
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
 [molchemist."0.1.3"]
 url = "https://packages.typst.org/preview/molchemist-0.1.3.tar.gz"
 hash = "sha256-8Vw4eYx3qmv4lMzgzevPoEoy25MoFOs1Q3XAmrdidOU="
@@ -30436,6 +30605,24 @@ license = [
 ]
 homepage = "https://github.com/eiglss/nomos"
 
+[non-boring-notes."0.1.0"]
+url = "https://packages.typst.org/preview/non-boring-notes-0.1.0.tar.gz"
+hash = "sha256-jaJFLzky/YUkj6WLSugs3Qxj9WEkFLE9j4z0Ielkngo="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "ctheorems_1_1_3",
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
 [non-unlabeled."0.2.0"]
 url = "https://packages.typst.org/preview/non-unlabeled-0.2.0.tar.gz"
 hash = "sha256-C0SSSI3oMfNCtr682qi3FbTxFEw2b828Ymfgm9yTftg="
@@ -30786,6 +30973,19 @@ license = [
     "MIT",
 ]
 
+[ntust-thesis-unofficial."1.3.0"]
+url = "https://packages.typst.org/preview/ntust-thesis-unofficial-1.3.0.tar.gz"
+hash = "sha256-FZBARXLd5r0YMRwvvZL+RlhT+WZL4dBAcZ8i39qd1jk="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "cuti_0_4_0",
+]
+description = "臺灣科技大學論文模板。Thesis template for National Taiwan University of Science and Technology"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/8LWXpg/ntust-thesis-unofficial-typst"
+
 [ntust-thesis-unofficial."1.2.0"]
 url = "https://packages.typst.org/preview/ntust-thesis-unofficial-1.2.0.tar.gz"
 hash = "sha256-GDQzhLs9/2gN9+O7dPqtzBQ8UN0HSFcFaXi62B3l6n0="
@@ -33808,6 +34008,22 @@ license = [
 ]
 homepage = "https://github.com/GiggleLiu/pixel-family"
 
+[pku-thesis-pass."0.2.0"]
+url = "https://packages.typst.org/preview/pku-thesis-pass-0.2.0.tar.gz"
+hash = "sha256-c1l0PjoHmCRrIhORYWZwuZkKpipSBYJfqUocDLpGH34="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_3",
+    "itemize_0_2_0",
+]
+description = "北京大学学位论文模板。Dissertation Thesis Template for Peking University (PKU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chuxinyuan/pku-thesis-pass"
+
 [pku-thesis-pass."0.1.0"]
 url = "https://packages.typst.org/preview/pku-thesis-pass-0.1.0.tar.gz"
 hash = "sha256-9LjOxXcw9O6ic9yw/VAAOOXs3cE2kgdr0Ht/2UJ/R0I="
@@ -34935,6 +35151,20 @@ license = [
 ]
 homepage = "https://github.com/nzy1997/qec-thrust"
 
+[qooklet."0.7.0"]
+url = "https://packages.typst.org/preview/qooklet-0.7.0.tar.gz"
+hash = "sha256-4dNZZbh2uyYC9WOdErv258Bcas8MQjhGq86coYQ5OoQ="
+typstDeps = [
+    "codly_1_3_0",
+    "hydra_0_6_3",
+    "theorion_0_6_0",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-qooklet.git"
+
 [qooklet."0.6.2"]
 url = "https://packages.typst.org/preview/qooklet-0.6.2.tar.gz"
 hash = "sha256-JvRS2fsu/qtAOuD3HIBcaww+lVVIeyN629EPOMIBJvA="
@@ -35134,6 +35364,16 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/qooklet.git"
 
+[quan."0.2.2"]
+url = "https://packages.typst.org/preview/quan-0.2.2.tar.gz"
+hash = "sha256-RfqVdmzMxpzRpWZEt3+g49z6+SXZkgcw9+xPXcapZk8="
+typstDeps = []
+description = "Circled numbers / 带圈数字"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-quan"
+
 [quan."0.2.1"]
 url = "https://packages.typst.org/preview/quan-0.2.1.tar.gz"
 hash = "sha256-QfRqmwT8hPpTRQymPtDi3OkAh5fjfsUDmIAfAGp9aMY="
@@ -35590,6 +35830,16 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/quill"
 
+[quill-assignment."0.1.0"]
+url = "https://packages.typst.org/preview/quill-assignment-0.1.0.tar.gz"
+hash = "sha256-2Lzk4I0eYVtrCpSWzFpyfsCoXfDuki8Rm+lkksmAfMw="
+typstDeps = []
+description = "A minimal, elegant academic assignment template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/h-jangra/quill-assignment"
+
 [quizforge."0.1.0"]
 url = "https://packages.typst.org/preview/quizforge-0.1.0.tar.gz"
 hash = "sha256-xCoMQkXuekmb/IbDmf51B8CCO+y4Iik6yFuA3s7lUdU="
@@ -38704,6 +38954,16 @@ license = [
 ]
 homepage = "https://github.com/OverflowCat/sigfig"
 
+[signal-resume."0.1.1"]
+url = "https://packages.typst.org/preview/signal-resume-0.1.1.tar.gz"
+hash = "sha256-gwaiJgbfoCV32GSMoRFxdqaeokpuVDS/+JZuM5mgL5s="
+typstDeps = []
+description = "Evidence-focused resumes built for reliable ATS parsing"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DavidSasson22/david-resume-template"
+
 [signal-resume."0.1.0"]
 url = "https://packages.typst.org/preview/signal-resume-0.1.0.tar.gz"
 hash = "sha256-DpOvNNa1H7oVci59tDbaEeLdHz1lI+xi3FdHF8Jvjik="
@@ -40557,6 +40817,17 @@ license = [
 ]
 homepage = "https://github.com/Riley719/typst-statementsp"
 
+[staunton."2.0.0"]
+url = "https://packages.typst.org/preview/staunton-2.0.0.tar.gz"
+hash = "sha256-OVTknjIgjO5uOlMCPh46CWog5dMhHqS5AzFm4AqsOO0="
+typstDeps = []
+description = "Chess publishing: boards, FEN/PGN diagrams, tables, outlines"
+license = [
+    "MIT",
+    "GPL-2.0-or-later",
+]
+homepage = "https://github.com/ndg6/staunton"
+
 [staunton."1.0.0"]
 url = "https://packages.typst.org/preview/staunton-1.0.0.tar.gz"
 hash = "sha256-qa/NZMDYDi9f+au/tL5vSbW+/+9LIlHqBgbSoVhinY8="
@@ -43108,6 +43379,16 @@ license = [
 ]
 homepage = "https://github.com/Danila-Bain/typst-theorems"
 
+[theoframe."0.2.0"]
+url = "https://packages.typst.org/preview/theoframe-0.2.0.tar.gz"
+hash = "sha256-/RXGTDLtwFS+/kMoUUNIAWkkz8b+7/UByhhnd7jPvNk="
+typstDeps = []
+description = "A mini Theorem Environments that is very easy to use"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/typst-theoframe"
+
 [theoframe."0.1.0"]
 url = "https://packages.typst.org/preview/theoframe-0.1.0.tar.gz"
 hash = "sha256-e7YuwdLiP3wKbln/w8XOScyQiP6CEXwVsQXyIeMpue0="
@@ -43581,6 +43862,18 @@ license = [
     "MIT",
 ]
 
+[tidymind."0.2.0"]
+url = "https://packages.typst.org/preview/tidymind-0.2.0.tar.gz"
+hash = "sha256-3gHSPRSc96hGMI/PSVHfws1Ph+EJGyczW5jTWlupXkk="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw tidy horizontal mind maps with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pierryangelo/tidymind"
+
 [tidymind."0.1.1"]
 url = "https://packages.typst.org/preview/tidymind-0.1.1.tar.gz"
 hash = "sha256-ipKzk1COSqNZeZPf/DWB43Chzci5Jwt2GX3rw71JE8E="
@@ -43822,6 +44115,16 @@ license = [
 ]
 homepage = "https://github.com/bastienvoirin/tierpist"
 
+[timble."1.2.1"]
+url = "https://packages.typst.org/preview/timble-1.2.1.tar.gz"
+hash = "sha256-JtupUQnvkwJ8ls6xWHCE7EjnPtscsW2WT+aA4ppH85E="
+typstDeps = []
+description = "Draw and style precise time tables with ease"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/timble"
+
 [timble."1.2.0"]
 url = "https://packages.typst.org/preview/timble-1.2.0.tar.gz"
 hash = "sha256-605yW4I0oVa5hqBMAsouJeQUrfDOawUsfu6/5yj2kfI="
@@ -44049,6 +44352,19 @@ license = [
     "MIT",
 ]
 
+[tntt."0.5.4"]
+url = "https://packages.typst.org/preview/tntt-0.5.4.tar.gz"
+hash = "sha256-R+i0AepK38auSOwy9LTWiXGs5WTwa6aQ3lajgOWyFus="
+typstDeps = [
+    "cuti_0_4_0",
+    "lovelace_0_3_1",
+]
+description = "Tntt is Not an official Typst Thesis Template for Tsinghua university (THU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
 [tntt."0.5.3"]
 url = "https://packages.typst.org/preview/tntt-0.5.3.tar.gz"
 hash = "sha256-P0MLPlJRtWY2PKg/+dhtGZ9t6NZ0SltWUDVudw3HOuI="
@@ -45232,6 +45548,18 @@ license = [
 ]
 homepage = "https://github.com/klnsdr/touying-htwk-stripes"
 
+[touying-liu-nyckel."0.1.1"]
+url = "https://packages.typst.org/preview/touying-liu-nyckel-0.1.1.tar.gz"
+hash = "sha256-Uh3vwz9eFBgBv+kOwFk/EP6iHN43FNGx+ZF2jK0WEBo="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A Simple Touying Theme for LiU (Linköping University, Sweden) branded slides"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.liu.se/erifr93/touying-liu-nyckel"
+
 [touying-liu-nyckel."0.1.0"]
 url = "https://packages.typst.org/preview/touying-liu-nyckel-0.1.0.tar.gz"
 hash = "sha256-K6zoKA0uYKQL9ZCQUfTXn3yXF9J+TZnJPdWTRSB/Ewc="
@@ -45418,6 +45746,20 @@ license = [
 ]
 homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
 
+[touying-quick."0.5.0"]
+url = "https://packages.typst.org/preview/touying-quick-0.5.0.tar.gz"
+hash = "sha256-QqR0h7fO/CqCBZavSHkIIJzyMZgXy4VpvNV8QhtBauw="
+typstDeps = [
+    "codly_1_3_0",
+    "theorion_0_6_0",
+    "touying_0_7_4",
+]
+description = "A quick-start template based on touying for academic reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/touying-quick.git"
+
 [touying-quick."0.4.2"]
 url = "https://packages.typst.org/preview/touying-quick-0.4.2.tar.gz"
 hash = "sha256-OJtyk4nIMIFZD5YR4g47FxJ5eq9VJudhDcfS+wQWkBI="
@@ -46894,6 +47236,18 @@ license = [
 ]
 homepage = "https://github.com/freundTech/typst-typearea"
 
+[typed-dsa."0.6.0"]
+url = "https://packages.typst.org/preview/typed-dsa-0.6.0.tar.gz"
+hash = "sha256-J0psZztIH/dFt8O02EFixHCWCmjsPA47Ct5DndVxSFE="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure and algorithm diagrams with operation transitions and teaching traces"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
 [typed-dsa."0.5.1"]
 url = "https://packages.typst.org/preview/typed-dsa-0.5.1.tar.gz"
 hash = "sha256-DpE4tY9wZi7bHApSrItzazAzMslb3XJAwVgyLsz60ZI="
@@ -46978,6 +47332,19 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-dsa"
 
+[typed-scores."0.3.0"]
+url = "https://packages.typst.org/preview/typed-scores-0.3.0.tar.gz"
+hash = "sha256-6QADL3Cdt+5P1dFQzzaGVaiYn99mjZ0bDXFXXa7ziPs="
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
 [typed-scores."0.2.0"]
 url = "https://packages.typst.org/preview/typed-scores-0.2.0.tar.gz"
 hash = "sha256-UwDe0gvc9TeF4Pb8Q8G20sBuiOMWk14a1N08Qa3/fLk="
@@ -51234,6 +51601,16 @@ license = [
 ]
 homepage = "https://github.com/baptiste/yaml-dadaism"
 
+[yap."0.1.0"]
+url = "https://packages.typst.org/preview/yap-0.1.0.tar.gz"
+hash = "sha256-xtfkauIF3UPa5R/8P4TGqI6w95RZnnKKdHWmTYmFF84="
+typstDeps = []
+description = "Add videos & speaker notes to paged documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/snlxnet/yap"
+
 [yats."0.1.0"]
 url = "https://packages.typst.org/preview/yats-0.1.0.tar.gz"
 hash = "sha256-xmyiwiJBqyFk/VUS6Z6Z/XJecb47demxKk68HdWBZao="
