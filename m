From: "Allemand Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-07-31
Date: Fri, 31 Jul 2026 20:41:54 +0000
Message-ID: <547892.patch.4beeea715020@nixpkgs.nixlore.dev>
In-Reply-To: <547892@nixpkgs.nixlore.dev>
References: <547892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547892/commits/4beeea71502079f157e8586ea10d556bdd2cdb02
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match Typst Universe as of 2026-07-31, at commit 1bd8f481a2325d244f27a223bc48ee7213b44223.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages data source: typst/packages@1bd8f48
- Nixpkgs upstream reference: NixOS/nixpkgs@a5edba4
---
 .../typst/typst-packages-from-universe.toml   | 2702 +++++++++++++++++
 1 file changed, 2702 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index b9366c5a93d7..690835a2b64a 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -264,6 +264,22 @@ license = [
 ]
 homepage = "https://github.com/whliao5am/acadennial-cv-typst-template"
 
+[accelerated-jacow."0.15.0"]
+url = "https://packages.typst.org/preview/accelerated-jacow-0.15.0.tar.gz"
+hash = "sha256-DWEwT0NRuNpXy03iwjOQ2jDdzBdCvjtMzOD78SnK3ug="
+typstDeps = [
+    "glossy_0_9_2",
+    "lilaq_0_6_0",
+    "physica_0_9_8",
+    "unify_0_8_1",
+]
+description = "Paper template for conference proceedings in accelerator physics"
+license = [
+    "GPL-3.0-only",
+    "MIT-0",
+]
+homepage = "https://github.com/eltos/accelerated-jacow/"
+
 [accelerated-jacow."0.14.1"]
 url = "https://packages.typst.org/preview/accelerated-jacow-0.14.1.tar.gz"
 hash = "sha256-eLjtiAPLyBFbY3rmGtzzwr6vbUA6SZyPsJy00yIArTk="
@@ -634,6 +650,57 @@ license = [
 ]
 homepage = "https://github.com/TomVer99/Typst-checklist-template"
 
+[aero-dhbw."0.4.1"]
+url = "https://packages.typst.org/preview/aero-dhbw-0.4.1.tar.gz"
+hash = "sha256-NNKa/+aZimjPQByZYDlilIqWow09Ii8iugAkF7O5Zzw="
+typstDeps = [
+    "codly_1_3_0",
+    "glossy_0_9_2",
+]
+description = "Template for TX000 papers at DHBW Ravensburg"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cocoveal/aero-dhbw"
+
+[aero-dhbw."0.4.0"]
+url = "https://packages.typst.org/preview/aero-dhbw-0.4.0.tar.gz"
+hash = "sha256-SiNZGd4ZT9gpMcngSqfu7RsQ0FixAX6rRpH04gsHlHw="
+typstDeps = [
+    "codly_1_3_0",
+    "glossy_0_9_2",
+]
+description = "Template for TX000 papers at DHBW Ravensburg"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cocoveal/aero-dhbw"
+
+[aero-dhbw."0.3.0"]
+url = "https://packages.typst.org/preview/aero-dhbw-0.3.0.tar.gz"
+hash = "sha256-NyHnIC+yR2R4aGPLWWD4Et+0tK0LgFObzoRrrJESxIQ="
+typstDeps = [
+    "codly_1_3_0",
+    "glossy_0_9_2",
+]
+description = "Template for TX000 papers at DHBW Ravensburg"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cocoveal/aero-dhbw"
+
+[aero-dhbw."0.2.1"]
+url = "https://packages.typst.org/preview/aero-dhbw-0.2.1.tar.gz"
+hash = "sha256-zEJ17g1zGsi2Ku+Nqsb6w3XOKxusfx0QGbtaKB5djbY="
+typstDeps = [
+    "glossy_0_9_2",
+]
+description = "Template for TX000 papers at DHBW Ravensburg"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cocoveal/aero-dhbw"
+
 [aero-dhbw."0.2.0"]
 url = "https://packages.typst.org/preview/aero-dhbw-0.2.0.tar.gz"
 hash = "sha256-QeQBBRzFwhqVU3BqZLM/1hLH7klcvbimKiGzXVh9tRs="
@@ -742,6 +809,16 @@ license = [
 ]
 homepage = "https://github.com/a-mhamdi/ailab-isetbz"
 
+[aio-studi-and-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/aio-studi-and-thesis-0.2.0.tar.gz"
+hash = "sha256-nUWgmzV7hr+8GhqCoq9shi4CVDkXx1/T9piZFoKgZEI="
+typstDeps = []
+description = "All-in-one template for students and theses"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fuchs-fabian/typst-template-aio-studi-and-thesis"
+
 [aio-studi-and-thesis."0.1.4"]
 url = "https://packages.typst.org/preview/aio-studi-and-thesis-0.1.4.tar.gz"
 hash = "sha256-IqyWMbHqHMycbNHU0xZNF7jbOEKjL526h7pT6u0oI7E="
@@ -1225,6 +1302,20 @@ license = [
 ]
 homepage = "https://github.com/Raunak12775/aloecius-aip"
 
+[altacv."1.6.0"]
+url = "https://packages.typst.org/preview/altacv-1.6.0.tar.gz"
+hash = "sha256-l/l3rTb9pnVFdG4sl0/Uuq+FKn4JC9cPuTSMbJ2Aho8="
+typstDeps = [
+    "fontawesome_0_6_1",
+    "gairm-import_0_8_1",
+    "zebra_0_1_0",
+]
+description = "Curriculum vitae driven by a JSON Resume-style data dict"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/alta-typst"
+
 [altacv."1.5.0"]
 url = "https://packages.typst.org/preview/altacv-1.5.0.tar.gz"
 hash = "sha256-9mT79OTp47a0grwQeP2gUU9t3qVh1MB+TzOhSERpL+Q="
@@ -1372,6 +1463,16 @@ license = [
 ]
 homepage = "https://gitlab.com/gasche/anr-aapg-fanmade-typst-template/"
 
+[ansi-render."0.9.2"]
+url = "https://packages.typst.org/preview/ansi-render-0.9.2.tar.gz"
+hash = "sha256-apsYwJyw8tLOwEw72eyZSJ6uvhaRN7YXOLZfzVtBPv4="
+typstDeps = []
+description = "provides a simple way to render text with ANSI escape sequences"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/8LWXpg/typst-ansi-render"
+
 [ansi-render."0.9.1"]
 url = "https://packages.typst.org/preview/ansi-render-0.9.1.tar.gz"
 hash = "sha256-f0AG5ligVnMTLI837yqiKgAcxZW9i17VuOKvfss0vss="
@@ -1949,6 +2050,16 @@ license = [
 ]
 homepage = "https://github.com/Coders-Compass/articulate-coderscompass"
 
+[ascii-ipa."2.2.0"]
+url = "https://packages.typst.org/preview/ascii-ipa-2.2.0.tar.gz"
+hash = "sha256-AP7EB4RO/UT0rnn0RdRmZhTClkbBGws5nOnVH295/Kw="
+typstDeps = []
+description = "Converter for ASCII representations of the International Phonetic Alphabet (IPA"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/imatpot/typst-ascii-ipa"
+
 [ascii-ipa."2.1.0"]
 url = "https://packages.typst.org/preview/ascii-ipa-2.1.0.tar.gz"
 hash = "sha256-ilmjuzDaas9+ZrVil76moJ+NMFChwO0tB/fPRcMIDtE="
@@ -2470,6 +2581,16 @@ license = [
 ]
 homepage = "https://github.com/dogezen/badgery"
 
+[baler."0.1.0"]
+url = "https://packages.typst.org/preview/baler-0.1.0.tar.gz"
+hash = "sha256-qTymG/JYuDJKoFJzlFTtmD644Pe7avqcsGufktmCCa8="
+typstDeps = []
+description = "Dynamically balance column sizes of grids and tables"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/yana-zhabura/baler.git"
+
 [bamdone-aiaa."0.2.0"]
 url = "https://packages.typst.org/preview/bamdone-aiaa-0.2.0.tar.gz"
 hash = "sha256-j93yBs23/EhKRpPwwNCn3By3ham0C7diQnv6jjlhcHg="
@@ -2625,6 +2746,18 @@ license = [
 ]
 homepage = "https://github.com/coli-saar/bananote"
 
+[bar-point."0.1.0"]
+url = "https://packages.typst.org/preview/bar-point-0.1.0.tar.gz"
+hash = "sha256-fxH2Mzkl/xifOnhfaL5WJot1Vsgo6a5u9BvtoF+mFSs="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "create backgammon diagrams and show checker movement"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mismatchtea/bar-point/"
+
 [barcala."0.3.0"]
 url = "https://packages.typst.org/preview/barcala-0.3.0.tar.gz"
 hash = "sha256-HkIqKNTmTMfQ6W4+2wpw4lnkZnp51uLFSwwZoc4Ajoo="
@@ -2832,6 +2965,30 @@ license = [
 ]
 homepage = "https://github.com/whliao5am/basic-letter-typst-template"
 
+[basic-cv-with-photo."0.2.11"]
+url = "https://packages.typst.org/preview/basic-cv-with-photo-0.2.11.tar.gz"
+hash = "sha256-a80BI6rBXNPi7gUFyLdbr2UmX4fxs7yexSVHEFSQYBI="
+typstDeps = [
+    "scienceicons_0_1_0",
+]
+description = "A simple, standard cv, with an optional photo"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/joelfischerr/basic-typst-resume-template"
+
+[basic-cv-with-photo."0.2.10"]
+url = "https://packages.typst.org/preview/basic-cv-with-photo-0.2.10.tar.gz"
+hash = "sha256-5LxtSoNp6vZ6kCN7YFZ19FHFtkzr39N32uw1sAVUpZ0="
+typstDeps = [
+    "scienceicons_0_1_0",
+]
+description = "A simple, standard cv, with an optional photo"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/joelfischerr/basic-typst-resume-template"
+
 [basic-document-props."0.1.0"]
 url = "https://packages.typst.org/preview/basic-document-props-0.1.0.tar.gz"
 hash = "sha256-7gHvmsHDUtFNELBPzr2bqGYh+FTk2aI98i2f6n9+SZM="
@@ -3096,6 +3253,29 @@ license = [
 ]
 homepage = "https://github.com/stuxf/basic-typst-resume-template"
 
+[beago-suite."0.2.0"]
+url = "https://packages.typst.org/preview/beago-suite-0.2.0.tar.gz"
+hash = "sha256-TArY2vAuuXZLfgXTMNTg7Tbr0bcMrPUOmBmLnDkXdik="
+typstDeps = [
+    "droplet_0_3_1",
+    "typearea_0_2_0",
+]
+description = "Minimal templates for drafts, articles, and fantasy books"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aaronmurniadi/beago-suite"
+
+[beago-suite."0.1.0"]
+url = "https://packages.typst.org/preview/beago-suite-0.1.0.tar.gz"
+hash = "sha256-krNLftBIfPLEKVnC9UyoLYlU3WegJIM9+g9vMRLJBLw="
+typstDeps = []
+description = "Minimal templates for quick drafts and structured articles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aaronmurniadi/beago-suite"
+
 [beam."0.1.1"]
 url = "https://packages.typst.org/preview/beam-0.1.1.tar.gz"
 hash = "sha256-JV6g1d684oTewhc0UfbQxHZvvPxUNLkBm0tB7PapoPM="
@@ -3130,6 +3310,16 @@ license = [
 ]
 homepage = "https://github.com/Tikitikitikidesuka/typst-upm-report"
 
+[beautiframe."0.4.0"]
+url = "https://packages.typst.org/preview/beautiframe-0.4.0.tar.gz"
+hash = "sha256-Ler8KNZmq+GEGewLhKPeEgADDX+ih2ZLoz1EQNCHYg8="
+typstDeps = []
+description = "Beautiful theorem-like environments with 9 styles and French math preset"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautiframe"
+
 [beautiframe."0.3.0"]
 url = "https://packages.typst.org/preview/beautiframe-0.3.0.tar.gz"
 hash = "sha256-qbP+FBj/cxgjPTgrFCJF1Wg7jgOtDvlNoUqiIfWjsXQ="
@@ -3160,6 +3350,16 @@ license = [
 ]
 homepage = "https://github.com/judgeNotFound/beautiful-abs"
 
+[beautitled."0.3.0"]
+url = "https://packages.typst.org/preview/beautitled-0.3.0.tar.gz"
+hash = "sha256-oC2N+gKwvlFKVzqBsVeWIgNqo7QAss8g/xCoUvtzXQk="
+typstDeps = []
+description = "Sleek print-friendly heading styles for chapters, sections, parts, and tables of contents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautitled"
+
 [beautitled."0.2.7"]
 url = "https://packages.typst.org/preview/beautitled-0.2.7.tar.gz"
 hash = "sha256-j+uWUfKIBPzR2Qm82r9IqY6osLEqNlWyJxilKylY7Mg="
@@ -3258,6 +3458,28 @@ license = [
 ]
 homepage = "https://github.com/Nasenbaer39/benplate"
 
+[bhs-school-bundle."0.3.2"]
+url = "https://packages.typst.org/preview/bhs-school-bundle-0.3.2.tar.gz"
+hash = "sha256-rUMXZEgTl9+KfXr/4Y4e4GBxxZsvt3NvKZoSOYrod2s="
+typstDeps = [
+    "mmdr_0_2_2",
+]
+description = "Professional thesis and report template for vocational high schools in Austria following formal requirements of HAK/HAS and Kolleg Imst (Austria), easily customizable for other schools. The Template contains necassary headlines and examples for images, tables, citations, etc"
+license = [
+    "MIT",
+]
+
+[bhs-school-bundle."0.3.1"]
+url = "https://packages.typst.org/preview/bhs-school-bundle-0.3.1.tar.gz"
+hash = "sha256-fVNomtGRehVW5b1SBsaS3+wITIBlx2/M7mSMMDwHoNs="
+typstDeps = [
+    "mmdr_0_2_2",
+]
+description = "Professional thesis and report template for vocational high schools in Austria following formal requirements of HAK/HAS and Kolleg Imst (Austria), easily customizable for other schools. The Template contains necassary headlines and examples for images, tables, citations, etc"
+license = [
+    "MIT",
+]
+
 [bhs-school-bundle."0.3.0"]
 url = "https://packages.typst.org/preview/bhs-school-bundle-0.3.0.tar.gz"
 hash = "sha256-IfAONCfpzsuxlK0eHO3qdajbp4nOUqO+ymWu7u785Cs="
@@ -3411,6 +3633,15 @@ license = [
 ]
 homepage = "https://github.com/garethwebber/business-report"
 
+[black-angular-frame."0.1.1"]
+url = "https://packages.typst.org/preview/black-angular-frame-0.1.1.tar.gz"
+hash = "sha256-SV5eoo6a7gIW73RCleAE9rmawtKxfVv6AmujH4iL3/A="
+typstDeps = []
+description = "Formal academic slide decks"
+license = [
+    "MIT",
+]
+
 [black-angular-frame."0.1.0"]
 url = "https://packages.typst.org/preview/black-angular-frame-0.1.0.tar.gz"
 hash = "sha256-uKeMIFv7qvGGhxhLFkUWgaiAHjWI2RVZaqC91ufr+8U="
@@ -3826,6 +4057,74 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."4.1.3"]
+url = "https://packages.typst.org/preview/bookly-4.1.3.tar.gz"
+hash = "sha256-fjWL69uI5/qVtbMldKuiemwKL83BXXsn2Lz0kEBMLtY="
+typstDeps = [
+    "equate_0_3_3",
+    "hydra_0_6_3",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A clean, customizable template for writing and publishing structured books with front matter, chapters, and consistent styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
+[bookly."4.1.2"]
+url = "https://packages.typst.org/preview/bookly-4.1.2.tar.gz"
+hash = "sha256-GDSTVYJxkQIpiPRzIvwhDNaVHiySUciE/udeufY8/bA="
+typstDeps = [
+    "equate_0_3_3",
+    "hydra_0_6_3",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A clean, customizable template for writing and publishing structured books with front matter, chapters, and consistent styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
+[bookly."4.1.1"]
+url = "https://packages.typst.org/preview/bookly-4.1.1.tar.gz"
+hash = "sha256-tmQ9dfvvPz01SmS/q1Jz3Byc4fgqDe6l13jfz1PxROU="
+typstDeps = [
+    "equate_0_3_3",
+    "hydra_0_6_3",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A clean, customizable template for writing and publishing structured books with front matter, chapters, and consistent styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
+[bookly."4.1.0"]
+url = "https://packages.typst.org/preview/bookly-4.1.0.tar.gz"
+hash = "sha256-IdJCzgs3lVPU0s9nEAzUHyv5D1wOhI4fPBnP2AlxMCI="
+typstDeps = [
+    "equate_0_3_3",
+    "hydra_0_6_3",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A clean, customizable template for writing and publishing structured books with front matter, chapters, and consistent styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
 [bookly."4.0.1"]
 url = "https://packages.typst.org/preview/bookly-4.0.1.tar.gz"
 hash = "sha256-PiIYSw+Ih7Kkc4774BGBvUWKNH02T3jZGaXCaVNcYj0="
@@ -4200,6 +4499,26 @@ license = [
 ]
 homepage = "https://app.radicle.xyz/nodes/seed.radicle.garden/rad:z3bYXx6FurPtAURke7sUV8ktrtFNt"
 
+[breather."0.1.0"]
+url = "https://packages.typst.org/preview/breather-0.1.0.tar.gz"
+hash = "sha256-iWXLHpQeyfV2y4Gnuwiu33XS/XbLcKWBhSasRxG+s18="
+typstDeps = []
+description = "Fix overlapping lines caused by tall inline math (display fractions, big operators, matrices) with a single show rule"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-breather"
+
+[breezy-report."0.1.0"]
+url = "https://packages.typst.org/preview/breezy-report-0.1.0.tar.gz"
+hash = "sha256-kz3UV7hdKVEhPMP1BPPMXXT33X7mnTmag2BqtoHCD0Y="
+typstDeps = []
+description = "Clean, colour-customisable engineering report template for university submissions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/brebarra/breezy-report"
+
 [briefs."0.3.0"]
 url = "https://packages.typst.org/preview/briefs-0.3.0.tar.gz"
 hash = "sha256-KwcoVABAl6yLHCyEtqeOYIOm/dEKcrbwkDQbpbGXHXQ="
@@ -4230,6 +4549,18 @@ license = [
 ]
 homepage = "https://github.com/tndrle/briefs"
 
+[brilliant-cv."4.1.0"]
+url = "https://packages.typst.org/preview/brilliant-cv-4.1.0.tar.gz"
+hash = "sha256-pTq2q8CkypDJgTHnpeV0UrYe2S5dkkjqdgq3jhOsYnc="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "💼 Modular, multilingual CV and cover letter template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/yunanwg/brilliant-CV"
+
 [brilliant-cv."4.0.1"]
 url = "https://packages.typst.org/preview/brilliant-cv-4.0.1.tar.gz"
 hash = "sha256-4VKrhm5fQg9dJoXYLqvb/+kKuGzB4klWtHawKZ/C7CA="
@@ -4816,6 +5147,21 @@ license = [
 ]
 homepage = "https://github.com/Lieunoir/calligraphics"
 
+[callisto."0.3.0"]
+url = "https://packages.typst.org/preview/callisto-0.3.0.tar.gz"
+hash = "sha256-9/1MbGlH161pgM0rrtwDADstHE7ns0kpokA3TpW3iqI="
+typstDeps = [
+    "based_0_2_0",
+    "cmarker_0_1_10",
+    "mitex_0_2_7",
+    "percencode_0_1_0",
+]
+description = "Read Jupyter notebooks and execute code blocks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sijow/callisto"
+
 [callisto."0.2.5"]
 url = "https://packages.typst.org/preview/callisto-0.2.5.tar.gz"
 hash = "sha256-xM9AJa+Lk7lUlrHC/VSJCBMSK+LlMKJc+bAPAsAf+tU="
@@ -6072,6 +6418,16 @@ license = [
 ]
 homepage = "https://github.com/soxfox42/chordish"
 
+[chordx."0.8.0"]
+url = "https://packages.typst.org/preview/chordx-0.8.0.tar.gz"
+hash = "sha256-rmLj2W3wLVPBSrC3HG7jRlWc8valuknIOvM5BOZNvgQ="
+typstDeps = []
+description = "A package to write song lyrics with chord diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ljgago/typst-chords"
+
 [chordx."0.7.0"]
 url = "https://packages.typst.org/preview/chordx-0.7.0.tar.gz"
 hash = "sha256-BtSAZgbtM9qnom95CVJWWAW6a5OMQvT8hbx2vFG8Ak0="
@@ -6341,6 +6697,20 @@ license = [
 ]
 homepage = "https://github.com/HPdell/typst-cineca"
 
+[circuiteria."0.2.1"]
+url = "https://packages.typst.org/preview/circuiteria-0.2.1.tar.gz"
+hash = "sha256-3OAmBXaAvPIxDaU0tNHcAyN1Z0jAX9x2vuLIAem29cA="
+typstDeps = [
+    "cetz_0_3_4",
+    "tidy_0_3_0",
+    "tidy_0_4_1",
+]
+description = "Drawing block circuits made easy, using CeTZ"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://git.kb28.ch/HEL/circuiteria"
+
 [circuiteria."0.2.0"]
 url = "https://packages.typst.org/preview/circuiteria-0.2.0.tar.gz"
 hash = "sha256-Ql3l9XV6sf94x2O6OJaedRusptFRINuNnCPF9DQDC84="
@@ -6368,6 +6738,26 @@ license = [
 ]
 homepage = "https://git.kb28.ch/HEL/circuiteria"
 
+[citegeist."0.3.1"]
+url = "https://packages.typst.org/preview/citegeist-0.3.1.tar.gz"
+hash = "sha256-MBiAHNLDRvt8WSsYFv9f7LCyqJCSCEenGDMP48J1vPg="
+typstDeps = []
+description = "Makes a Bibtex bibliography available as a Typst dictionary"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/typst-citegeist"
+
+[citegeist."0.3.0"]
+url = "https://packages.typst.org/preview/citegeist-0.3.0.tar.gz"
+hash = "sha256-NFMJjxWXkNiB5+mR47KXQe7/V2VH1iweF1bbmBii1gk="
+typstDeps = []
+description = "Makes a Bibtex bibliography available as a Typst dictionary"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/typst-citegeist"
+
 [citegeist."0.2.2"]
 url = "https://packages.typst.org/preview/citegeist-0.2.2.tar.gz"
 hash = "sha256-6FjnhgdUFhKmhn+3RE/AyUUJjOvb4LyzAAq7xKZfcx0="
@@ -6684,6 +7074,32 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[classic-msc-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/classic-msc-thesis-0.1.0.tar.gz"
+hash = "sha256-nuvxVcTUdzPcEPL0wCSxDcCiaoBh2YFndY1G3qmTb8g="
+typstDeps = []
+description = "A classic, formal Master's thesis with full front and back matter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Cobos-Bioinfo/classic-msc-thesis"
+
+[classic-ppgsi."0.1.0"]
+url = "https://packages.typst.org/preview/classic-ppgsi-0.1.0.tar.gz"
+hash = "sha256-VF0an9DTNoH/XxWuJoW/hrx4iKX3fvzvfDbmM/QbXXk="
+typstDeps = [
+    "cetz_0_5_2",
+    "cheq_0_4_0",
+    "codly_1_3_0",
+    "glossy_0_9_2",
+    "lilaq_0_6_0",
+]
+description = "ABNT dissertation/thesis template for PPgSI-EACH-USP (port of abntex2ppgsi"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ppgsi-lab/classic-ppgsi"
+
 [classic-thesis-uct."0.1.1"]
 url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.1.tar.gz"
 hash = "sha256-LXxM8JARS/v/X0IwmpKFXdSMlB9wJTxbWfFL0C0Z3Xk="
@@ -7271,6 +7687,20 @@ license = [
 ]
 homepage = "https://github.com/testspieler09/clean-hwr-template"
 
+[clean-math-paper."0.2.8"]
+url = "https://packages.typst.org/preview/clean-math-paper-0.2.8.tar.gz"
+hash = "sha256-WM8G1Wbrraa7+FmK47ppGQVgLaNnx0sg7DHETdmFNmk="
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
 [clean-math-paper."0.2.7"]
 url = "https://packages.typst.org/preview/clean-math-paper-0.2.7.tar.gz"
 hash = "sha256-uUEhyGLPFGUjMKeTxzUxtRcvix5ObNS7a+M4bUOUUMk="
@@ -7503,6 +7933,21 @@ license = [
 ]
 homepage = "https://github.com/sebaseb98/clean-math-thesis"
 
+[clean-othaw."0.3.6"]
+url = "https://packages.typst.org/preview/clean-othaw-0.3.6.tar.gz"
+hash = "sha256-Ib8YLb136qPfYY4GJnnYFL68UwcCeb2ayv5n0bMU6jc="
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
 [clean-othaw."0.3.5"]
 url = "https://packages.typst.org/preview/clean-othaw-0.3.5.tar.gz"
 hash = "sha256-s9Z8RY6FKA6GhVzrBx3dGhXW1eqjesNtxEU0eCAG2qA="
@@ -7761,6 +8206,16 @@ license = [
 ]
 homepage = "https://gitlab.com/hartang/typst/cloudy"
 
+[cmarker."0.1.10"]
+url = "https://packages.typst.org/preview/cmarker-0.1.10.tar.gz"
+hash = "sha256-TArP7mI2Y5tu8Jzq9XvCOQWsn5Y3H6oT2LQ0OTT8P/s="
+typstDeps = []
+description = "Transpile CommonMark Markdown to Typst, from within Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SabrinaJewson/cmarker.typ"
+
 [cmarker."0.1.9"]
 url = "https://packages.typst.org/preview/cmarker-0.1.9.tar.gz"
 hash = "sha256-wsNigPwNVFzEPYa1f78PNbJ73lvs3g/Zcio215URyEc="
@@ -8026,6 +8481,16 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-codelst"
 
+[codepoint."0.2.2"]
+url = "https://packages.typst.org/preview/codepoint-0.2.2.tar.gz"
+hash = "sha256-ZlqbtK5TmI6gVfNGTSG1jnzVDRgjVfwCvSjaxveqEmM="
+typstDeps = []
+description = "Utilities for creating programming labs and exams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/oseda-dev/codepoint"
+
 [codepoint."0.2.1"]
 url = "https://packages.typst.org/preview/codepoint-0.2.1.tar.gz"
 hash = "sha256-RedHx+9KR32bXdBZ4tOZJESKqGitcX0pm6VWTHK8QBw="
@@ -8488,6 +8953,22 @@ license = [
 ]
 homepage = "https://github.com/micheledusi/Combo"
 
+[community-cnam-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/community-cnam-thesis-0.1.0.tar.gz"
+hash = "sha256-iy5QmU8j+3Ch/ufX/stXh6GMCmNsy1p+FosmlfLFm8w="
+typstDeps = [
+    "bookly_4_1_3",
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
 [community-gzqy-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/community-gzqy-thesis-0.1.0.tar.gz"
 hash = "sha256-RvlRNRd8pwtP1R5TcZ2Y8Dh0xy1j12h9QABNLmUxynE="
@@ -8623,6 +9104,18 @@ license = [
 ]
 homepage = "https://github.com/daniel-alegria3/typst-complete-unsaac"
 
+[computer-framer."1.0.0"]
+url = "https://packages.typst.org/preview/computer-framer-1.0.0.tar.gz"
+hash = "sha256-vDG8BVEdRv36LZ0suBc2qCAQ2re0XI/2u1WK7HAMyY4="
+typstDeps = [
+    "shadowed_0_3_0",
+]
+description = "Put content inside beautiful, immersive desktop window frames, with a variety of themes to choose from"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/dayala1/computer-framer"
+
 [conch."0.1.0"]
 url = "https://packages.typst.org/preview/conch-0.1.0.tar.gz"
 hash = "sha256-51loloarpJygA/JPssSXygGpzxQDgBx7MRmkJDv+yE4="
@@ -8737,6 +9230,26 @@ license = [
 ]
 homepage = "https://github.com/ODAncona/confusion-matrix"
 
+[conic-toan."0.3.1"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.1.tar.gz"
+hash = "sha256-pi31drWUlWD0uK7dlROv9X6nuAgx0bql1is8BD8txJ4="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
+[conic-toan."0.3.0"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.0.tar.gz"
+hash = "sha256-dS5E2huDmPZNtAsuGkJAwtynw1PmQbC9oY6hz+cH/ws="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
 [conjak."0.2.3"]
 url = "https://packages.typst.org/preview/conjak-0.2.3.tar.gz"
 hash = "sha256-fkmBeHJwFg9GFov7/H3bco1UqNMZxq4sTkt9Ovx7MLE="
@@ -8791,6 +9304,15 @@ license = [
 ]
 homepage = "https://github.com/dmetzler/un-cours-avec-l-ia"
 
+[coral-cv."0.1.0"]
+url = "https://packages.typst.org/preview/coral-cv-0.1.0.tar.gz"
+hash = "sha256-9TJwyoEU6j5s+hc7L7nYYCPWKD3MGhcW523oCgm4OPs="
+typstDeps = []
+description = "Elegant coral-accented CV and cover letter for job applications"
+license = [
+    "MIT-0",
+]
+
 [corkscrew."0.1.0"]
 url = "https://packages.typst.org/preview/corkscrew-0.1.0.tar.gz"
 hash = "sha256-hE+2q9yspm23+4cyJRxFu7nSd11KU+VEPArP98MIBcA="
@@ -8852,6 +9374,16 @@ license = [
 ]
 homepage = "https://github.com/kamack38/cram-snap"
 
+[crisp-cv."1.0.0"]
+url = "https://packages.typst.org/preview/crisp-cv-1.0.0.tar.gz"
+hash = "sha256-CycEpzial8zNU3b0NQDp89u9o1nHgxzB5gPHj/aOwN4="
+typstDeps = []
+description = "Clean, concise CV with sensible defaults and easy customization"
+license = [
+    "Unlicense",
+]
+homepage = "https://codeberg.org/nn3s/crisp-cv"
+
 [cross-circle."1.0.0"]
 url = "https://packages.typst.org/preview/cross-circle-1.0.0.tar.gz"
 hash = "sha256-6F/9XU2w4VXsBjkeaiIkmPi9Qnifuy/q/vC5tWbfqCU="
@@ -9129,6 +9661,18 @@ license = [
 ]
 homepage = "https://github.com/hpdell/ctyp"
 
+[ctz-euclide."0.2.0"]
+url = "https://packages.typst.org/preview/ctz-euclide-0.2.0.tar.gz"
+hash = "sha256-WogIAB8HkAcHRP36khFs6kWEej/vROs/LlcpEzdobSA="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Euclidean geometry constructions and drawing, a port of the LaTeX tkz-euclide package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-ctz-euclide"
+
 [ctz-euclide."0.1.5"]
 url = "https://packages.typst.org/preview/ctz-euclide-0.1.5.tar.gz"
 hash = "sha256-6u7S0x0Y+EU/1lrj5m0YyFb8VkaxEUw6Lp3jutpZBSc="
@@ -9213,6 +9757,19 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/curli"
 
+[curriculo-acad."0.1.2"]
+url = "https://packages.typst.org/preview/curriculo-acad-0.1.2.tar.gz"
+hash = "sha256-mxkTVsOtTwRbzRiwGQTkC2ylVEPiX2uaKpAnLQlC/Hw="
+typstDeps = [
+    "datify_1_0_1",
+    "datify-core_1_0_0",
+]
+description = "Creating a CV from your LATTES entries"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/philkleer/curriculo-acad"
+
 [curriculo-acad."0.1.1"]
 url = "https://packages.typst.org/preview/curriculo-acad-0.1.1.tar.gz"
 hash = "sha256-v7+XoGwewZE6PUJbF+fTF679BTH0HkgBzU+yvCQ+Jis="
@@ -9695,6 +10252,18 @@ license = [
 ]
 homepage = "https://www.github.com/victuarvi/dati-basati"
 
+[datify."1.3.0"]
+url = "https://packages.typst.org/preview/datify-1.3.0.tar.gz"
+hash = "sha256-1seovRRa8BLPxpvSeA/k9zggcv/TjjOedElEUu9Qzkk="
+typstDeps = [
+    "datify-core_2_1_0",
+]
+description = "Flexible, locale-aware date formatting. Leverages datify-core for internationalization and supports CLDR-style date patterns"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jeomhps/datify"
+
 [datify."1.0.1"]
 url = "https://packages.typst.org/preview/datify-1.0.1.tar.gz"
 hash = "sha256-zu/vnvYJe0SgtdjLiY6kTWl12bkyu2oqBRoxHDCLLIM="
@@ -9759,6 +10328,16 @@ license = [
 ]
 homepage = "https://github.com/Jeomhps/datify"
 
+[datify-core."2.1.0"]
+url = "https://packages.typst.org/preview/datify-core-2.1.0.tar.gz"
+hash = "sha256-PodwLpxL8GORYuBYjVKjPQhRJYPoqdgVLzEOFNgHQHU="
+typstDeps = []
+description = "Localization data and date formatting patterns, powered by CLDR. Backend for Datify, reusable in any project"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jeomhps/datify-core"
+
 [datify-core."1.0.0"]
 url = "https://packages.typst.org/preview/datify-core-1.0.0.tar.gz"
 hash = "sha256-esUWhE9bQZiEoM+FBkEypMpIS2Jwg5GvOHElfXo+P8U="
@@ -10003,6 +10582,24 @@ license = [
 ]
 homepage = "https://github.com/profetia/defined"
 
+[definitely-not-isec-slides."1.1.0"]
+url = "https://packages.typst.org/preview/definitely-not-isec-slides-1.1.0.tar.gz"
+hash = "sha256-BebfAaRdQSBfNkFu8c8bhF7MORUR2e7Cv6wCDWxW8dc="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "fletcher_0_5_8",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+    "touying_0_7_4",
+    "use-tabler-icons_0_20_0",
+]
+description = "An unofficial ISEC TUGraz slides template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ecomaikgolf/typst-isec-slides-template"
+
 [definitely-not-isec-slides."1.0.1"]
 url = "https://packages.typst.org/preview/definitely-not-isec-slides-1.0.1.tar.gz"
 hash = "sha256-WYSUwzTpoDCa+rkYnPC9NAvdmb+AwemyW/WjGiMUi8U="
@@ -10225,6 +10822,38 @@ license = [
 ]
 homepage = "https://github.com/0rphee/derive-it"
 
+[dhbw-oderso."2.3.0"]
+url = "https://packages.typst.org/preview/dhbw-oderso-2.3.0.tar.gz"
+hash = "sha256-gCyXWsz7Yzmh5I2poE/KMtS0G3IiKx6AQWTP1H18Pt8="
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
+[dhbw-oderso."2.2.0"]
+url = "https://packages.typst.org/preview/dhbw-oderso-2.2.0.tar.gz"
+hash = "sha256-g89UG21C3NYquyrJTO/+XXLaKXKjPuc2wNVkk246DNE="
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
 [diagraph."0.3.7"]
 url = "https://packages.typst.org/preview/diagraph-0.3.7.tar.gz"
 hash = "sha256-6TnXXx0zQzZryH6L7Dh5EICe39sZM9la7OQc+wbWK6M="
@@ -10548,6 +11177,18 @@ license = [
     "MIT",
 ]
 
+[diffst."0.1.0"]
+url = "https://packages.typst.org/preview/diffst-0.1.0.tar.gz"
+hash = "sha256-BiIsKG9dnIk7+/9I2L65ljVA/6+6TEoNmJp5RrKh6pQ="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Side-by-side document diff reports"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+
 [digestify."0.2.0"]
 url = "https://packages.typst.org/preview/digestify-0.2.0.tar.gz"
 hash = "sha256-zhWY1dLELc/Rh8PiRKgY3FAAHbpHcJVyPuIVIa3gVGk="
@@ -10645,6 +11286,16 @@ license = [
 ]
 homepage = "https://github.com/nathan-ed/typst-package-diorama"
 
+[diprint."0.1.1"]
+url = "https://packages.typst.org/preview/diprint-0.1.1.tar.gz"
+hash = "sha256-kK+j2n1zmLPktjR/kQPuvvsfWMASHcaNDgrrUpglN0Y="
+typstDeps = []
+description = "arXiv-style papers that compile to HTML and PDF"
+license = [
+    "MIT",
+]
+homepage = "https://git.sr.ht/~wyli/diprint"
+
 [discount."0.1.0"]
 url = "https://packages.typst.org/preview/discount-0.1.0.tar.gz"
 hash = "sha256-ndq9d6V5fyaugVkfEwD8VI/v5VfDQ8rZhTs9q3HaxiA="
@@ -10825,6 +11476,16 @@ license = [
     "Unlicense",
 ]
 
+[dragonling."0.3.1"]
+url = "https://packages.typst.org/preview/dragonling-0.3.1.tar.gz"
+hash = "sha256-s5oKKMoh7wruoZl/MFVOekKxp8/1vyPIRYgwMHEW82M="
+typstDeps = []
+description = "For creating Dungeons & Dragons 5E content including adventures, stat blocks, spell cards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/coljac/typst-dnd5e"
+
 [dragonling."0.3.0"]
 url = "https://packages.typst.org/preview/dragonling-0.3.0.tar.gz"
 hash = "sha256-jbn/XMhBEAKZi5c2In3eqVz6Dec7eYGFbRJ+oH/E0nk="
@@ -11176,6 +11837,16 @@ license = [
 ]
 homepage = "https://github.com/syqwq-OMG/ecnu-math-hwk"
 
+[econ-working-paper."0.6.0"]
+url = "https://packages.typst.org/preview/econ-working-paper-0.6.0.tar.gz"
+hash = "sha256-7VvhSu2YsxbaLYhH80+bj8HB1SPAYyzKkPUbE7hCd9A="
+typstDeps = []
+description = "Working-paper template for SSRN and social science manuscripts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/statzhero/econ-working-paper"
+
 [econ-working-paper."0.5.1"]
 url = "https://packages.typst.org/preview/econ-working-paper-0.5.1.tar.gz"
 hash = "sha256-ZhAU5bm+U9f5Q8Xym8ErZqKsc+5KI521NTfu2GQZnSI="
@@ -11247,6 +11918,16 @@ license = [
     "MIT",
 ]
 
+[efilrst."0.3.3"]
+url = "https://packages.typst.org/preview/efilrst-0.3.3.tar.gz"
+hash = "sha256-+qCadoEBFAPVKOsaZAoCugUMqqxmGoti4UCYxj+TJxg="
+typstDeps = []
+description = "A simple referenceable list library"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jmigual/typst-efilrst"
+
 [efilrst."0.3.2"]
 url = "https://packages.typst.org/preview/efilrst-0.3.2.tar.gz"
 hash = "sha256-oBjix+GtlekSToHjLgn9deZWmjRZoqxWGvMbNLWUpMQ="
@@ -11338,6 +12019,20 @@ license = [
     "MIT",
 ]
 
+[eggs."0.9.0"]
+url = "https://packages.typst.org/preview/eggs-0.9.0.tar.gz"
+hash = "sha256-Tw4qQw/kFqrZAQ6kdOnybaBL2IadsQE8UUih9lOC1DI="
+typstDeps = [
+    "elembic_1_1_1",
+    "headcount_0_1_1",
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
 [eggs."0.8.0"]
 url = "https://packages.typst.org/preview/eggs-0.8.0.tar.gz"
 hash = "sha256-FWRd2YA6zMFiVzSwZ3eokiWh0c7vllsuhB2GtSGa6N4="
@@ -12007,6 +12702,16 @@ license = [
     "MIT",
 ]
 
+[ensl-internship."0.1.0"]
+url = "https://packages.typst.org/preview/ensl-internship-0.1.0.tar.gz"
+hash = "sha256-OSWpIReSmm/ghfcXw56sgC1vV3U9Yv9ATb/pz0AxCto="
+typstDeps = []
+description = "A unofficial template for internship reports at ENS de Lyon"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AdrienGuimbal/typst-report-template-ens-lyon"
+
 [enunciado-facil-fcfm."0.1.0"]
 url = "https://packages.typst.org/preview/enunciado-facil-fcfm-0.1.0.tar.gz"
 hash = "sha256-sJQRnJ7opLSbBWTcS9YNOCQlZ2lYiuMAGBSeeC3MChM="
@@ -12234,6 +12939,17 @@ license = [
 ]
 homepage = "git@github.com:Thumuss/brainfuck.git"
 
+[ethz-cadmo-inspired-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/ethz-cadmo-inspired-thesis-0.1.0.tar.gz"
+hash = "sha256-mDZleaAZ5qHgtrZufME7Hv9xmqpAqHrSeGVZe1jQ8wQ="
+typstDeps = [
+    "wordometer_0_1_5",
+]
+description = "Thesis inspired by the ETHZ CADMO group"
+license = [
+    "MIT",
+]
+
 [ethz-iis-assignment."1.0.0"]
 url = "https://packages.typst.org/preview/ethz-iis-assignment-1.0.0.tar.gz"
 hash = "sha256-1igZuf92d5mG/JNbHrrvR7YhVYi8HQ0dNfHabfLC4ZI="
@@ -12435,6 +13151,65 @@ license = [
     "Unlicense",
 ]
 
+[examy."0.2.0"]
+url = "https://packages.typst.org/preview/examy-0.2.0.tar.gz"
+hash = "sha256-qk9mXxV63bgDl0nHTjTevpKfPCXD6vzyZL9pWhK6gtc="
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
+[exemel."0.1.0"]
+url = "https://packages.typst.org/preview/exemel-0.1.0.tar.gz"
+hash = "sha256-9WcyX+FpPjEqJR7dJ2B+0kzV8mJ8LVmhO4qiQuvVvWY="
+typstDeps = []
+description = "Encode Typst values to XML and make Atom feeds"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/wensimehrp/exemel"
+
+[exercise-bank."0.6.1"]
+url = "https://packages.typst.org/preview/exercise-bank-0.6.1.tar.gz"
+hash = "sha256-+ZzncBWAEE/D8+iHiBGw05FXJL9ws3aPGZqUDxu0zKs="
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
+[exercise-bank."0.6.0"]
+url = "https://packages.typst.org/preview/exercise-bank-0.6.0.tar.gz"
+hash = "sha256-ziKZtL8hwUXGSBnBR4zycPZGMWm6fP00ozgpjoZ9TIE="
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
+[exercise-bank."0.5.2"]
+url = "https://packages.typst.org/preview/exercise-bank-0.5.2.tar.gz"
+hash = "sha256-e+CDxKnNNJcFuZJY4J2Ds2eFcAtc/hzJ2vhKvy5aykY="
+typstDeps = []
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
 [exercise-bank."0.5.1"]
 url = "https://packages.typst.org/preview/exercise-bank-0.5.1.tar.gz"
 hash = "sha256-PyVOfoV212hTb8DFaiTkzwVQaJutXgfcNzF8WC0MyeM="
@@ -12912,6 +13687,17 @@ license = [
 ]
 homepage = "https://github.com/sjames/diagramgrid"
 
+[faithful-acmart."0.1.0"]
+url = "https://packages.typst.org/preview/faithful-acmart-0.1.0.tar.gz"
+hash = "sha256-BKPoDzSkG54Qq7k3cZxdcwVNVWu6pC6IUsUS5zBnqM0="
+typstDeps = []
+description = "Every ACM paper format, matching LaTeX acmart"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/fzaiser/faithful-acmart"
+
 [fancy-affil."0.1.0"]
 url = "https://packages.typst.org/preview/fancy-affil-0.1.0.tar.gz"
 hash = "sha256-3w4k0AfmEp+wvXIkC1koKjIQxkQm3zLBrNgNh7IfNw0="
@@ -13488,6 +14274,18 @@ license = [
     "MIT",
 ]
 
+[fitchcraft."1.0.1"]
+url = "https://packages.typst.org/preview/fitchcraft-1.0.1.tar.gz"
+hash = "sha256-0CwJVKFwaJ0IW7B3jk1Ea9XoIsjHzSL63JDW0MgjQ04="
+typstDeps = [
+    "swank-tex_0_1_0",
+]
+description = "Fitch-style proof diagrams"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/ykrem/fitch"
+
 [fitchcraft."1.0.0"]
 url = "https://packages.typst.org/preview/fitchcraft-1.0.0.tar.gz"
 hash = "sha256-ZzMLGrRj4FVc6J7Vl/OXutFghurj73IwxoNBMAjpmzg="
@@ -14555,6 +15353,17 @@ license = [
 ]
 homepage = "https://github.com/confusedkernel/fubell"
 
+[fun-article."0.2.0"]
+url = "https://packages.typst.org/preview/fun-article-0.2.0.tar.gz"
+hash = "sha256-TBMov1t8KjeV6z4Q7yUjpgYXGTfR7zdcT7F+jTVtIqU="
+typstDeps = [
+    "droplet_0_3_1",
+]
+description = "Playful two-column research article"
+license = [
+    "MIT",
+]
+
 [fun-article."0.1.0"]
 url = "https://packages.typst.org/preview/fun-article-0.1.0.tar.gz"
 hash = "sha256-rCPEg97okVZKaaqrmmnZZZOMNNMPdoDz3HHSSk1kKTQ="
@@ -14601,6 +15410,16 @@ license = [
 ]
 homepage = "https://github.com/ludwig-austermann/typst-funarray"
 
+[functable."0.1.0"]
+url = "https://packages.typst.org/preview/functable-0.1.0.tar.gz"
+hash = "sha256-aaFdzAm8CiB1gfPDAWDJqz8saza4nXR8xa15TtN8Gn8="
+typstDeps = []
+description = "Sign, variation, and convexity tables in the French tkz-tab style, plus value tables (tableaux de valeurs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-functable"
+
 [furiruby."0.1.0"]
 url = "https://packages.typst.org/preview/furiruby-0.1.0.tar.gz"
 hash = "sha256-jV0hvG8+awQ1RPDEGEzirIHTh61Za9tgfhlUN2U9SL0="
@@ -14808,6 +15627,16 @@ license = [
 ]
 homepage = "https://github.com/MatheSchool/typst-g-exam"
 
+[gairm-import."0.9.0"]
+url = "https://packages.typst.org/preview/gairm-import-0.9.0.tar.gz"
+hash = "sha256-2fDyhe6VcwX68bCOWYjZR9fuz2lKfOveJDj0kzyl5po="
+typstDeps = []
+description = "Parses and validates JSON against JSON Schema and returns a normalised dict; built-in support for JSON Resumes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/gairm-import"
+
 [gairm-import."0.8.1"]
 url = "https://packages.typst.org/preview/gairm-import-0.8.1.tar.gz"
 hash = "sha256-FGxwc/a7Jq29jjBvNtkuR7JcSkmJg9CULQ5IWSzzY/k="
@@ -15006,6 +15835,26 @@ license = [
 ]
 homepage = "https://github.com/pku-typst/gb7714-bilingual"
 
+[gbt9704-gongwen."0.2.0"]
+url = "https://packages.typst.org/preview/gbt9704-gongwen-0.2.0.tar.gz"
+hash = "sha256-eyhjdGjhEfiedFaX9bqXGm7eUvLjRFZUMSYEQbtXidY="
+typstDeps = []
+description = "适配 GB/T 9704-2012 公文格式模板 / adapts Chinese GB/T 9704-2012 document format template"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/typst-gbt9704"
+
+[gbt9704-gongwen."0.1.0"]
+url = "https://packages.typst.org/preview/gbt9704-gongwen-0.1.0.tar.gz"
+hash = "sha256-HTjsXX+pTs2Flvh4OhVnFJM7CwrPqjwA+pqpfe6PA4I="
+typstDeps = []
+description = "适配 GB/T 9704-2012 公文格式模板 / adapts Chinese GB/T 9704-2012 document format template"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/typst-gbt9704"
+
 [genealotree."0.3.0"]
 url = "https://packages.typst.org/preview/genealotree-0.3.0.tar.gz"
 hash = "sha256-zRq5Wn25rsrmFXiThlVhPhEQYU5/umgmJ5XK5tKoa34="
@@ -16234,6 +17083,30 @@ license = [
 ]
 homepage = "https://github.com/jbirnick/typst-great-theorems"
 
+[gribouille."0.6.0"]
+url = "https://packages.typst.org/preview/gribouille-0.6.0.tar.gz"
+hash = "sha256-qOgyA6C2rZwdVj+UVXpYglphNp3ecU5xJ3eekOgz73I="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
+[gribouille."0.5.0"]
+url = "https://packages.typst.org/preview/gribouille-0.5.0.tar.gz"
+hash = "sha256-oMIoEf3T6t9vWCehlJyAkzM4DQNyeu0Ra2b12cs2SCs="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
 [gribouille."0.4.1"]
 url = "https://packages.typst.org/preview/gribouille-0.4.1.tar.gz"
 hash = "sha256-TfS+Np6uXSR1YiPr0NUMfx+SD3SllyTzDruIXGKnInc="
@@ -16294,6 +17167,17 @@ license = [
 ]
 homepage = "https://github.com/mcanouil/gribouille"
 
+[grid-cv."0.1.0"]
+url = "https://packages.typst.org/preview/grid-cv-0.1.0.tar.gz"
+hash = "sha256-9AMITpkoYLZJ2J8pF9yWRMUngjFODZ5TX+fqi24SIlc="
+typstDeps = []
+description = "Plain single-column CV with a two-column skills grid"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/davidculemann/typst-templates"
+
 [griddle."0.2.1"]
 url = "https://packages.typst.org/preview/griddle-0.2.1.tar.gz"
 hash = "sha256-PRRuRiCeohdspe8m2m9MV1t4M7f3h13O4eLhhLUr3pY="
@@ -16667,6 +17551,16 @@ license = [
 ]
 homepage = "https://github.com/habaneraa/typst-resume-one-page"
 
+[hadronic-rirekisho."0.1.0"]
+url = "https://packages.typst.org/preview/hadronic-rirekisho-0.1.0.tar.gz"
+hash = "sha256-+4c+9sofVK+0FasLNF+dEcxm1tku+cQ/utJpB821qqo="
+typstDeps = []
+description = "A template for a traditional Japanese rirekisho (履歴書) resume"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/yoshphys/typst-hadronic-rirekisho"
+
 [hagakiii."0.1.0"]
 url = "https://packages.typst.org/preview/hagakiii-0.1.0.tar.gz"
 hash = "sha256-cIJ562PgOM0flVEhS+7tyuMX+SH/2rxlifpqI5PBr+E="
@@ -16677,6 +17571,26 @@ license = [
 ]
 homepage = "https://github.com/34j/typst-hagakiii"
 
+[haita."0.3.0"]
+url = "https://packages.typst.org/preview/haita-0.3.0.tar.gz"
+hash = "sha256-W58ymRG2ozfFVlr+h6sM7iFUGRvJRSKmIY7SEJzy/10="
+typstDeps = []
+description = "Make Web documentation w/o external tools"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/wensimehrp/haita"
+
+[haita."0.2.1"]
+url = "https://packages.typst.org/preview/haita-0.2.1.tar.gz"
+hash = "sha256-Ca09JHYGwi3A+cNuuyQM0JgBeF0RQ7OdzhqzPzm5tk4="
+typstDeps = []
+description = "Make Web documentation w/o external tools"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/wensimehrp/haita"
+
 [hallon."0.1.3"]
 url = "https://packages.typst.org/preview/hallon-0.1.3.tar.gz"
 hash = "sha256-9kcl4hljULasqs0HIg3aRotQXLsnuFySehrROqCNOio="
@@ -16796,6 +17710,16 @@ license = [
 ]
 homepage = "https://codeberg.org/hannesknoll/hannes-thesis"
 
+[hanqing."0.1.1"]
+url = "https://packages.typst.org/preview/hanqing-0.1.1.tar.gz"
+hash = "sha256-ele7GzcZ0Wt8yW4iFZMHMS6GJk82aM/U7N+j+Mmz/E0="
+typstDeps = []
+description = "A manual/handbook template with full Chinese typography support (CJK fonts, custom cover pages, flexible TOC styles"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/hanqing"
+
 [hanqing."0.1.0"]
 url = "https://packages.typst.org/preview/hanqing-0.1.0.tar.gz"
 hash = "sha256-kkcAIcgZGDIZtwMa0yV0+adilI3tiXcM8XI1VUyCGRE="
@@ -16896,6 +17820,16 @@ license = [
 ]
 homepage = "https://github.com/Moelf/harvard-gsas-thesis-oat"
 
+[haw-hamburg."0.9.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-0.9.0.tar.gz"
+hash = "sha256-BRLlNzcQ3KV8AiFACDHuidTii6itPhL1VZ9qLylhTAs="
+typstDeps = []
+description = "Unofficial template for writing a report or thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg."0.8.2"]
 url = "https://packages.typst.org/preview/haw-hamburg-0.8.2.tar.gz"
 hash = "sha256-Ng/+9jzDXj12jtcxfv6FvXW3jjnhghOJuYTjGLkRFGA="
@@ -17051,6 +17985,19 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-bachelor-thesis."0.9.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.9.0.tar.gz"
+hash = "sha256-dvGXX6gkoL/jBBH5DDgD2/nEH0qC14etgyrfWSn5QSY="
+typstDeps = [
+    "glossarium_0_5_10",
+    "haw-hamburg_0_9_0",
+]
+description = "Unofficial template for writing a bachelor-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-bachelor-thesis."0.8.2"]
 url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.8.2.tar.gz"
 hash = "sha256-NOKwuIeq2Wxzj/i6AZBmgUNFuQCsXjg42WpzjLQtIRc="
@@ -17220,6 +18167,31 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-expose."0.9.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-expose-0.9.0.tar.gz"
+hash = "sha256-Xqc+BjMgczOlZK8tVyP+d4WAmj3EkpisIMrpvS9iEgM="
+typstDeps = [
+    "haw-hamburg_0_9_0",
+]
+description = "Unofficial template for writing an exposé (thesis proposal) in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
+[haw-hamburg-master-thesis."0.9.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.9.0.tar.gz"
+hash = "sha256-eEqDvJdzLcNeu0uhOEf3nFzxiyuPU2peH3XqxiiVUdo="
+typstDeps = [
+    "glossarium_0_5_10",
+    "haw-hamburg_0_9_0",
+]
+description = "Unofficial template for writing a master-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-master-thesis."0.8.2"]
 url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.8.2.tar.gz"
 hash = "sha256-WRoO7CHAtwGCCy6aAZeAMOadbq+KHDfRMh385DB3b3Y="
@@ -17389,6 +18361,19 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-report."0.9.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.9.0.tar.gz"
+hash = "sha256-z/ndGFPdwTAx0ABb/dzdscveHhdsW6ZgHZ7yjX5eFH0="
+typstDeps = [
+    "glossarium_0_5_10",
+    "haw-hamburg_0_9_0",
+]
+description = "Unofficial template for writing a report in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-report."0.8.2"]
 url = "https://packages.typst.org/preview/haw-hamburg-report-0.8.2.tar.gz"
 hash = "sha256-SaDjKYQ3+VhxJsP58MZgN51L0uAOHTYBGfnoBV8r0A0="
@@ -17578,6 +18563,15 @@ license = [
 ]
 homepage = "https://github.com/jbirnick/typst-headcount"
 
+[heading-resume."0.1.0"]
+url = "https://packages.typst.org/preview/heading-resume-0.1.0.tar.gz"
+hash = "sha256-JciU2OFndhGk4nhLT3J32TQn4MCjS0o3mck+DlMr7so="
+typstDeps = []
+description = "Editorial resume with a crisp two-column layout"
+license = [
+    "MIT-0",
+]
+
 [hei-synd-report."0.4.0"]
 url = "https://packages.typst.org/preview/hei-synd-report-0.4.0.tar.gz"
 hash = "sha256-igFD94gO28c8cHZzkq/ZSoBB6/6EzjHQ6TrWxOG8z8E="
@@ -19494,6 +20488,21 @@ license = [
 ]
 homepage = "https://github.com/ad-si/invoice-maker"
 
+[invoice-pro."0.4.0"]
+url = "https://packages.typst.org/preview/invoice-pro-0.4.0.tar.gz"
+hash = "sha256-JUS7thdGes0RBM4kEu6MxyBL8rTv3B6ynAEJcgjecBg="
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
 [invoice-pro."0.3.2"]
 url = "https://packages.typst.org/preview/invoice-pro-0.3.2.tar.gz"
 hash = "sha256-2CAjqosq3NDdIznNjVNmo6hNNyeQmK3tkpgu6HPwRp0="
@@ -19639,6 +20648,15 @@ license = [
 ]
 homepage = "https://github.com/neuralpain/ipsum"
 
+[iridis."0.2.0"]
+url = "https://packages.typst.org/preview/iridis-0.2.0.tar.gz"
+hash = "sha256-RVb9v8RQFCCVaqP8x4PxzAPU/ldqI4KJcEqY1SJb+ec="
+typstDeps = []
+description = "A package to colors matching parenthesis"
+license = [
+    "MIT",
+]
+
 [iridis."0.1.0"]
 url = "https://packages.typst.org/preview/iridis-0.1.0.tar.gz"
 hash = "sha256-ryceOZ0JS+SN90DO7C1n5D2sqizhM9yrXgW+Oxuo8UA="
@@ -20935,6 +21953,16 @@ license = [
 ]
 homepage = "https://git.kb28.ch/HEL/jumble"
 
+[jurlstify."0.3.0"]
+url = "https://packages.typst.org/preview/jurlstify-0.3.0.tar.gz"
+hash = "sha256-meOakB7lrOcv8Kjjk0z+08kxepKdLyQlASNhHZ0yJ5s="
+typstDeps = []
+description = "URL typesetting with line-break opportunities, inspired by LaTeX's url package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-jurlstify"
+
 [jurlstify."0.2.1"]
 url = "https://packages.typst.org/preview/jurlstify-0.2.1.tar.gz"
 hash = "sha256-pCZttmCDBcQ4yudN21txfliTC/rTh2W0EpUm8ZSeNG4="
@@ -21019,6 +22047,17 @@ license = [
     "AGPL-3.0-or-later",
 ]
 
+[juti."0.1.1"]
+url = "https://packages.typst.org/preview/juti-0.1.1.tar.gz"
+hash = "sha256-VT9TJCRWTgehkpnsNMGIRF1KjnzY2OESvoKijOITpfA="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "Template for writing articles for JUTI: Jurnal Ilmiah Teknologi Informasi"
+license = [
+    "MIT",
+]
+
 [juti."0.1.0"]
 url = "https://packages.typst.org/preview/juti-0.1.0.tar.gz"
 hash = "sha256-vwofcakl0Ouiq6jY2aNTAc4pFywpTYnOgUG5xbpr5v0="
@@ -21107,6 +22146,18 @@ license = [
 ]
 homepage = "https://github.com/derekchai/typst-karnaugh-map"
 
+[kalt."0.1.0"]
+url = "https://packages.typst.org/preview/kalt-0.1.0.tar.gz"
+hash = "sha256-iRJWxyCJk3A9rE+O8wHI57k3qJYgDWTNs1Q5o0N1la0="
+typstDeps = [
+    "sertyp_0_1_5",
+]
+description = "nested equation evaluation without limits"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uhrendoktor/kalt"
+
 [kanjimo."0.1.0"]
 url = "https://packages.typst.org/preview/kanjimo-0.1.0.tar.gz"
 hash = "sha256-6caBsc8kZytwVe0XEPiX0qiw5xPe0lPWDwGJVZcRCzE="
@@ -21221,6 +22272,19 @@ license = [
 ]
 homepage = "https://github.com/williambdean/keepsake"
 
+[keyle."0.4.0"]
+url = "https://packages.typst.org/preview/keyle-0.4.0.tar.gz"
+hash = "sha256-K8chDewNytta/ogD+ymBIuBPGZQ3RfxiZCIP5xY90t4="
+typstDeps = [
+    "codelst_2_0_2",
+    "tidy_0_4_3",
+]
+description = "This package provides a simple way to style keyboard shortcuts in your documentation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wesleyel/keyle"
+
 [keyle."0.3.0"]
 url = "https://packages.typst.org/preview/keyle-0.3.0.tar.gz"
 hash = "sha256-bLo/nn6JJBYX8mSJSX3dd34GcyRlKaGcG7/NZLpN8Bg="
@@ -21759,6 +22823,18 @@ license = [
 ]
 homepage = "https://github.com/HellOwhatAs/larnt/tree/master/examples/larnt_typst"
 
+[larrow."1.2.0"]
+url = "https://packages.typst.org/preview/larrow-1.2.0.tar.gz"
+hash = "sha256-NvYtnHmacXDXnCT79/RQCGFS1YAuw1x7cYqeBZMbhh0="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw and style arrows between labels"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/larrow"
+
 [larrow."1.1.0"]
 url = "https://packages.typst.org/preview/larrow-1.1.0.tar.gz"
 hash = "sha256-i+Jly3WmG5cPyg4wym4FJH+fyEs0ZXvgfhlO0rYH+O0="
@@ -21805,6 +22881,16 @@ license = [
 ]
 homepage = "https://github.com/IsaacTay/lasagna.git"
 
+[lasaveur."0.1.5"]
+url = "https://packages.typst.org/preview/lasaveur-0.1.5.tar.gz"
+hash = "sha256-Qk0ElZOreNHAQ1Ek9HLYxQV2I6sv2zIUqc1UjcVaPXE="
+typstDeps = []
+description = "Porting vim-latex's math shorthands to Typst.  An accommendating vim syntax file is provided in the repo"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/yangwenbo99/typst-lasaveur"
+
 [lasaveur."0.1.4"]
 url = "https://packages.typst.org/preview/lasaveur-0.1.4.tar.gz"
 hash = "sha256-rtbnsArQc2OnD9R62s+dCO1QKQqbW3DepOkyZ+vvjLc="
@@ -22956,6 +24042,18 @@ license = [
 ]
 homepage = "https://github.com/Moka-Reads/machiatto"
 
+[magic-cubes."0.1.0"]
+url = "https://packages.typst.org/preview/magic-cubes-0.1.0.tar.gz"
+hash = "sha256-JDmGUaaY/Gq77nArKoE3iGKC807hmVatumWkayCHj60="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Represent Rubik's cubes of arbitrary size and apply algorithms to them"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/RodAlc24/magic-cubes"
+
 [magic-isprs."0.1.0"]
 url = "https://packages.typst.org/preview/magic-isprs-0.1.0.tar.gz"
 hash = "sha256-qi6zaeVo+ZD+Yzrqq3HPwgRe2ZylZ1bQINqrHuCvaOo="
@@ -22997,6 +24095,16 @@ license = [
 ]
 homepage = "https://github.com/NanamiNakano/typst-mahou-cv"
 
+[malos-presets."1.4.0"]
+url = "https://packages.typst.org/preview/malos-presets-1.4.0.tar.gz"
+hash = "sha256-l3frbhFPkYgKFRMENfD1teDJzBa66wcRm9ZVAG2SB7I="
+typstDeps = []
+description = "A set of bare-bones presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MDLC01/malos-presets"
+
 [malos-presets."1.3.0"]
 url = "https://packages.typst.org/preview/malos-presets-1.3.0.tar.gz"
 hash = "sha256-6LNt7JeWRSuEwvGnK1e1B2vmyVo0SsCxXgziIL1/NEg="
@@ -23373,6 +24481,16 @@ license = [
 ]
 homepage = "https://github.com/senaalem/ISMIN_reports_template"
 
+[maquette."0.1.2"]
+url = "https://packages.typst.org/preview/maquette-0.1.2.tar.gz"
+hash = "sha256-hDs+6YluhszrWul03/cZ17acDtdkrANgnPq35NyLlR4="
+typstDeps = []
+description = "🫖 Render 3D models (PLY, STL, OBJ) as SVG or PNG images"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bernsteining/maquette"
+
 [maquette."0.1.1"]
 url = "https://packages.typst.org/preview/maquette-0.1.1.tar.gz"
 hash = "sha256-y9mtIyb4LzX1Fp4eIeZth3OVgC+Jnf4iB3DE6XasQdA="
@@ -23568,6 +24686,17 @@ license = [
 ]
 homepage = "https://github.com/cskeeters/typst-markly"
 
+[mastermind."0.1.0"]
+url = "https://packages.typst.org/preview/mastermind-0.1.0.tar.gz"
+hash = "sha256-bwhVRmcd3H0KL34hiS0l+EE89mLPYdfkVTR15W3s3Lc="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw UML class diagrams"
+license = [
+    "GPL-3.0-or-later",
+]
+
 [matador."0.1.0"]
 url = "https://packages.typst.org/preview/matador-0.1.0.tar.gz"
 hash = "sha256-Bh8ffOsuxYAV9WzqP6T4fw1WBCsA0d6i8QAFDyRrkV0="
@@ -23578,6 +24707,19 @@ license = [
 ]
 homepage = "https://github.com/AcqRel/matador"
 
+[materia."0.1.0"]
+url = "https://packages.typst.org/preview/materia-0.1.0.tar.gz"
+hash = "sha256-eRkGu9SBeXDMlzP8aDC9DFezIymuQCNRA2O6ZBibOCE="
+typstDeps = [
+    "cetz_0_5_2",
+    "scenery_0_1_0",
+]
+description = "Visualize crystal, reciprocal, and electronic structures"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/scenery"
+
 [materialize."0.1.0"]
 url = "https://packages.typst.org/preview/materialize-0.1.0.tar.gz"
 hash = "sha256-ClLTXUw8tuMwagbd61cYTFq5qdVJLGdW91cHsxgReC4="
@@ -23717,6 +24859,30 @@ license = [
 ]
 homepage = "https://github.com/sxdl/MCM-Typst-template"
 
+[mcx."0.4.1"]
+url = "https://packages.typst.org/preview/mcx-0.4.1.tar.gz"
+hash = "sha256-UX5dx8IrC5vgUxT/vGFCHC9T9mwZrn3VFG5P+IxZRyA="
+typstDeps = [
+    "suiji_0_5_1",
+]
+description = "Typesetting randomized multiple-choice exams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/1zumiSagiri/mcx"
+
+[mcx."0.4.0"]
+url = "https://packages.typst.org/preview/mcx-0.4.0.tar.gz"
+hash = "sha256-yXHHv+r0ad+nuz7svpfN3XMZWATUgl+tZajhTjRHLRQ="
+typstDeps = [
+    "suiji_0_5_1",
+]
+description = "Typesetting randomized multiple-choice exams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/1zumiSagiri/mcx"
+
 [mcx."0.3.0"]
 url = "https://packages.typst.org/preview/mcx-0.3.0.tar.gz"
 hash = "sha256-aPlouAc11Zs7+jwIhNZzy3XcVvA6gcWec6FOGDQ8atU="
@@ -24091,6 +25257,18 @@ license = [
 ]
 homepage = "https://github.com/Latias94/merman"
 
+[mesa."0.1.0"]
+url = "https://packages.typst.org/preview/mesa-0.1.0.tar.gz"
+hash = "sha256-troki8xIzgGZBaY4pCPhtt1Chq619HPDALk+GfikMwg="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw semiconductor devices and fabrication process flows from GDS layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/digiefel/mesa"
+
 [messeji."0.3.0"]
 url = "https://packages.typst.org/preview/messeji-0.3.0.tar.gz"
 hash = "sha256-vqIQjUdm4KvrDNTr5SnWqzVwSkG/dRVvQy/0W6o0P/g="
@@ -24515,6 +25693,34 @@ license = [
 ]
 homepage = "https://github.com/Dav1com/minerva-report-fcfm"
 
+[minerva-thesis."0.2.4"]
+url = "https://packages.typst.org/preview/minerva-thesis-0.2.4.tar.gz"
+hash = "sha256-J1i9KnJh7g9SCRJMd4VGo+XA7BBySlIqd5UrF6Ws5o8="
+typstDeps = [
+    "abbr_0_3_1",
+    "alexandria_0_2_2",
+    "subpar_0_2_2",
+]
+description = "Doctoral and master's theses following guidelines at Ghent University and providing some additional functions and features"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lvandevelde/typst-minerva-thesis"
+
+[minerva-thesis."0.2.3"]
+url = "https://packages.typst.org/preview/minerva-thesis-0.2.3.tar.gz"
+hash = "sha256-b1LNQLdLzpG3p7w97jKC+P63IQpfJv6Q68WIJJ/SKto="
+typstDeps = [
+    "abbr_0_3_1",
+    "alexandria_0_2_2",
+    "subpar_0_2_2",
+]
+description = "Doctoral and master's theses following guidelines at Ghent University and providing some additional functions and features"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lvandevelde/typst-minerva-thesis"
+
 [minerva-thesis."0.2.2"]
 url = "https://packages.typst.org/preview/minerva-thesis-0.2.2.tar.gz"
 hash = "sha256-4cBh4CjYwfSq06mnx1wzsi5yl5TAJWzYQQWPGx5230Y="
@@ -25048,6 +26254,19 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/mitex"
 
+[mkuipers-ulusofona."0.1.0"]
+url = "https://packages.typst.org/preview/mkuipers-ulusofona-0.1.0.tar.gz"
+hash = "sha256-86STUsFnaprzy+cc1i7XKjGJdsq3pSzA019/0DeVpfI="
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
 [mmdr."0.2.2"]
 url = "https://packages.typst.org/preview/mmdr-0.2.2.tar.gz"
 hash = "sha256-XhUOJ+rCjIjTD+lMWHUtfVm+1AHnfSjpMy2A/mXdb90="
@@ -25220,6 +26439,20 @@ license = [
 ]
 homepage = "https://github.com/mosrat/modern-bnu-thesis"
 
+[modern-buaa-thesis."0.4.0"]
+url = "https://packages.typst.org/preview/modern-buaa-thesis-0.4.0.tar.gz"
+hash = "sha256-nINPSMaf/3NIAci+k31BngJc+UDhY/iv6zpJzn4cQs4="
+typstDeps = [
+    "cuti_0_3_0",
+    "gb7714-bilingual_0_2_3",
+    "subpar_0_2_2",
+]
+description = "A modern thesis template for BUAA"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wangjq4214/buaa-thesis"
+
 [modern-buaa-thesis."0.3.0"]
 url = "https://packages.typst.org/preview/modern-buaa-thesis-0.3.0.tar.gz"
 hash = "sha256-8j2ty7eFPROZOABsC6qqW2otByUupHy5pYHRaodkcC0="
@@ -25289,6 +26522,16 @@ license = [
 ]
 homepage = "https://github.com/wangjq4214/buaa-thesis"
 
+[modern-class-presentation."0.1.0"]
+url = "https://packages.typst.org/preview/modern-class-presentation-0.1.0.tar.gz"
+hash = "sha256-z3jIriaUT7KIzF1HtmPrjrmD8gWJs63W9a3f63jwjr0="
+typstDeps = []
+description = "A polished, classroom-focused presentation template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aurghya-0/modern-class-presentation"
+
 [modern-cqut-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-cqut-thesis-0.1.0.tar.gz"
 hash = "sha256-75yWFP5K6VmsPKff/BvzKHK15Bch6CwRXEHsTIaZJYQ="
@@ -25761,6 +27004,24 @@ license = [
 ]
 homepage = "https://gitlab.hkust-gz.edu.cn/jlu625/typst-thesis-template"
 
+[modern-hsh-thesis."1.1.2"]
+url = "https://packages.typst.org/preview/modern-hsh-thesis-1.1.2.tar.gz"
+hash = "sha256-r4v265vRxplf70jhByGnHrzMOPRrVXoszojoz4iIPV4="
+typstDeps = [
+    "big-todo_0_2_0",
+    "codly_1_3_0",
+    "gentle-clues_1_2_0",
+    "gloss-awe_0_0_5",
+    "hydra_0_6_0",
+    "treet_0_1_1",
+    "wrap-it_0_1_1",
+]
+description = "Template for writing a bachelors or masters thesis at the Hochschule Hannover, Faculty 4"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MrToWy/hsh-thesis"
+
 [modern-hsh-thesis."1.1.1"]
 url = "https://packages.typst.org/preview/modern-hsh-thesis-1.1.1.tar.gz"
 hash = "sha256-X7gt1MdV8F+vArCrPDwMfLlA3ZndNgo0tOXJo7OV/8M="
@@ -25923,6 +27184,16 @@ license = [
 ]
 homepage = "https://github.com/DzmingLi/hust-cse-report"
 
+[modern-innopolis-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/modern-innopolis-thesis-0.1.2.tar.gz"
+hash = "sha256-JFaQ5+OiHTWLY9e9/jKBgynk+1GqFmaLRCONA6u86mM="
+typstDeps = []
+description = "Thesis template for Innopolis University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sh3b0/innopolis-thesis"
+
 [modern-innopolis-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/modern-innopolis-thesis-0.1.1.tar.gz"
 hash = "sha256-+YuIJ3O4kjaq47dwcAjzYie9jscS6OOcqzOqpb67ha8="
@@ -26363,6 +27634,16 @@ license = [
 ]
 homepage = "https://github.com/pku-typst/pkuthss-typst"
 
+[modern-project-report."0.1.0"]
+url = "https://packages.typst.org/preview/modern-project-report-0.1.0.tar.gz"
+hash = "sha256-Y++MMDVD9bZ0yTTVVrjcbq6ae1XZvA6NoGkSudrnr7M="
+typstDeps = []
+description = "A clean, modern college and university project report template with dynamic running headers, cover page, and structured outlines"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aurghya-0/Project-Report-Typst"
+
 [modern-report-umfds."0.1.2"]
 url = "https://packages.typst.org/preview/modern-report-umfds-0.1.2.tar.gz"
 hash = "sha256-YVoSuE6U+FJFLTe71/8vFpd3oP6bRGQ6ovBAiniVUWU="
@@ -27901,6 +29182,15 @@ license = [
 ]
 homepage = "https://github.com/pavelzw/moderner-cv"
 
+[modernpro-coverletter."1.0.0"]
+url = "https://packages.typst.org/preview/modernpro-coverletter-1.0.0.tar.gz"
+hash = "sha256-rLnuS6Bu0a5Cn84kxauGdeEbKOMSvFJHUhDjlJxHe9w="
+typstDeps = []
+description = "A clean, modern cover letter and statement template for academic and professional applications"
+license = [
+    "MIT",
+]
+
 [modernpro-coverletter."0.0.8"]
 url = "https://packages.typst.org/preview/modernpro-coverletter-0.0.8.tar.gz"
 hash = "sha256-8TsyXOSsDAIvcJZNxouoIAux/MQPmVtRZsdngt77dQg="
@@ -27993,6 +29283,15 @@ license = [
 ]
 homepage = "https://github.com/jxpeng98/typst-coverletter"
 
+[modernpro-cv."2.0.0"]
+url = "https://packages.typst.org/preview/modernpro-cv-2.0.0.tar.gz"
+hash = "sha256-1ZA1sOlbtJApd4swq4b6vARghA4YIRcyj2I3wFHZAX8="
+typstDeps = []
+description = "A clean, modern CV template for academic and professional applications"
+license = [
+    "MIT",
+]
+
 [modernpro-cv."1.3.0"]
 url = "https://packages.typst.org/preview/modernpro-cv-1.3.0.tar.gz"
 hash = "sha256-fgBsthfHyAxPRn2NeSl6vsbQMKCxr+ELa7Fcct7qcFo="
@@ -28118,6 +29417,21 @@ license = [
 ]
 homepage = "https://github.com/Universitaet-Bremen/typst-template-slides"
 
+[molchemist."0.1.3"]
+url = "https://packages.typst.org/preview/molchemist-0.1.3.tar.gz"
+hash = "sha256-8Vw4eYx3qmv4lMzgzevPoEoy25MoFOs1Q3XAmrdidOU="
+typstDeps = [
+    "alchemist_0_2_0",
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
 [molchemist."0.1.2"]
 url = "https://packages.typst.org/preview/molchemist-0.1.2.tar.gz"
 hash = "sha256-o2mhQLggGNnrC7nTNHGqcfk7W068RPMMzTYkA9Ni/IY="
@@ -28154,6 +29468,30 @@ license = [
 ]
 homepage = "https://github.com/rice8y/molchemist"
 
+[molfig."0.1.3"]
+url = "https://packages.typst.org/preview/molfig-0.1.3.tar.gz"
+hash = "sha256-xnmdzWKTq5v/wbSOq9rBxkRpoRQFuaxcuSoJiZM61KU="
+typstDeps = [
+    "maquette_0_1_1",
+]
+description = "Render molecular structures through maquette"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molfig"
+
+[molfig."0.1.2"]
+url = "https://packages.typst.org/preview/molfig-0.1.2.tar.gz"
+hash = "sha256-Q1aU3RjDpV9EVCdT+CCn6Y5ZdCZlFfJWB7X8JNPzFaA="
+typstDeps = [
+    "maquette_0_1_1",
+]
+description = "Render molecular structures through maquette"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molfig"
+
 [molfig."0.1.1"]
 url = "https://packages.typst.org/preview/molfig-0.1.1.tar.gz"
 hash = "sha256-iTn8VjxqjpeBdatua0Kunki0gRuw/x7BtfPI//teEM0="
@@ -28377,6 +29715,16 @@ license = [
 ]
 homepage = "https://github.com/sa1g/dnd-typst-template"
 
+[na-arabox."0.1.0"]
+url = "https://packages.typst.org/preview/na-arabox-0.1.0.tar.gz"
+hash = "sha256-PwcJqftrA83PcHuPGJ1g39JJzw4H1UK+nkObPruejpY="
+typstDeps = []
+description = "A package for creating Arabic RTL boxes with customizable styles and shadow effects"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/naam11/na-arabox"
+
 [nabcv."0.1.0"]
 url = "https://packages.typst.org/preview/nabcv-0.1.0.tar.gz"
 hash = "sha256-1emo1I238TwYLfzSK5WJpGc6x0N55LuhadYSuZLqqNI="
@@ -28930,6 +30278,16 @@ license = [
     "MIT",
 ]
 
+[nexus-tools."0.2.0"]
+url = "https://packages.typst.org/preview/nexus-tools-0.2.0.tar.gz"
+hash = "sha256-8wsKzL2WIFRjUfxc8sle1BgNqJEk1c+EEo+kDd9VHgg="
+typstDeps = []
+description = "Easily implement and reuse tools and components across projects"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayconfmelo/nexus-tools"
+
 [nexus-tools."0.1.0"]
 url = "https://packages.typst.org/preview/nexus-tools-0.1.0.tar.gz"
 hash = "sha256-cmvim5LfDkcl1PoTRJLSOTnfQ5O0L49/3q7gPtk36o0="
@@ -29270,6 +30628,19 @@ license = [
 ]
 homepage = "https://github.com/FlandiaYingman/note-me"
 
+[noteworks."0.2.0"]
+url = "https://packages.typst.org/preview/noteworks-0.2.0.tar.gz"
+hash = "sha256-43XkZLELsdmh5ys0zxq6VewKgxvuBHWz4DaYDhmiDnc="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+]
+description = "Modular educational notes with themed blocks and plots"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sihooleebd/noteworks"
+
 [noteworthy."0.4.0"]
 url = "https://packages.typst.org/preview/noteworthy-0.4.0.tar.gz"
 hash = "sha256-QleTxxjKKuHG6qmHhBJS9ydphKF+VuVIbtPz6kxXxHc="
@@ -29415,6 +30786,19 @@ license = [
     "MIT",
 ]
 
+[ntust-thesis-unofficial."1.2.0"]
+url = "https://packages.typst.org/preview/ntust-thesis-unofficial-1.2.0.tar.gz"
+hash = "sha256-GDQzhLs9/2gN9+O7dPqtzBQ8UN0HSFcFaXi62B3l6n0="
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
 [ntust-thesis-unofficial."1.1.0"]
 url = "https://packages.typst.org/preview/ntust-thesis-unofficial-1.1.0.tar.gz"
 hash = "sha256-vs29UEFyy8PGzge1eoHYQ9qbIBW5W18k2pSzm81Q4Bk="
@@ -29553,6 +30937,18 @@ license = [
 ]
 homepage = "https://github.com/flaribbit/numbly"
 
+[numera."0.0.1"]
+url = "https://packages.typst.org/preview/numera-0.0.1.tar.gz"
+hash = "sha256-B48n1jj65weykBAPBSmqmkqs6CguV3ZapB1HwpWJS7U="
+typstDeps = [
+    "equate_0_3_3",
+]
+description = "Per-chapter figure and equation numbering, subfigure numbering, numbering functions that can render differently for references, equate package compatibility"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/mohe2015/numera"
+
 [numeris-scribere."0.1.3"]
 url = "https://packages.typst.org/preview/numeris-scribere-0.1.3.tar.gz"
 hash = "sha256-OaCojRh5WlU/0y8N5n9938iaDVRjldSnjtg7iiJIIFc="
@@ -29782,6 +31178,18 @@ license = [
 ]
 homepage = "https://github.com/jdpieck/oasis-align"
 
+[obelisk."0.2.0"]
+url = "https://packages.typst.org/preview/obelisk-0.2.0.tar.gz"
+hash = "sha256-fynYxEK6yk6EoFgI9h55PDDHaGGKlijBn/o+dvS9ApE="
+typstDeps = [
+    "hydra_0_6_3",
+]
+description = "A high-precision, print-ready, Bauhaus-inspired note-taking template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/atzlt/obelisk-template"
+
 [obelisk."0.1.0"]
 url = "https://packages.typst.org/preview/obelisk-0.1.0.tar.gz"
 hash = "sha256-ea7LWzmv8tFT8ey/QgC/LAkVcboKjvCOaAtlYJUMeuE="
@@ -30219,6 +31627,18 @@ license = [
 ]
 homepage = "https://github.com/andrea-orione/orionotes"
 
+[ornacover."0.1.0"]
+url = "https://packages.typst.org/preview/ornacover-0.1.0.tar.gz"
+hash = "sha256-mif8nJH+KzsqqJcaH1rMnMxQXG7VGQEc8C88/shJEPA="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Ornamental covers package for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/naam11/ornacover"
+
 [ornamentalyst."0.1.0"]
 url = "https://packages.typst.org/preview/ornamentalyst-0.1.0.tar.gz"
 hash = "sha256-BY+T0CUtWbwNq7ICACNA9zDYAkpGpdC9HLBjQtCBE9w="
@@ -30259,6 +31679,17 @@ license = [
 ]
 homepage = "https://github.com/neruthes/ose-pic-typst"
 
+[ost-ifs-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/ost-ifs-thesis-1.0.0.tar.gz"
+hash = "sha256-yemwRrzqS0Gh4V20gPqPKCdcx+axovn3iUqFTpaHx4w="
+typstDeps = [
+    "zebraw_0_6_3",
+]
+description = "A thesis template for the IFS Institute for Software at OST Eastern Switzerland University of Applied Sciences, using the OST visual style"
+license = [
+    "MIT",
+]
+
 [ostfriesen-layout."0.1.0"]
 url = "https://packages.typst.org/preview/ostfriesen-layout-0.1.0.tar.gz"
 hash = "sha256-LjQb2C6xpIBvOMPhgr3bXmmJrPggk/wB7YNDsgSCAR0="
@@ -30419,6 +31850,18 @@ license = [
 ]
 homepage = "https://github.com/RubixDev/typst-outrageous"
 
+[owl-lst-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/owl-lst-thesis-0.1.0.tar.gz"
+hash = "sha256-JehP1VHjZj8ZoqxxgCrm0tFase+1dml8yUxTNDCeFx0="
+typstDeps = [
+    "pergamon_0_8_0",
+]
+description = "Thesis in the LST department at Saarland University"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/coli-saar/typst-lst-template"
+
 [owlbear."0.0.1"]
 url = "https://packages.typst.org/preview/owlbear-0.0.1.tar.gz"
 hash = "sha256-hOzglktgOt9SDguI8hxIv2KS2pK9yLSFIjw9NEaPWmI="
@@ -30588,6 +32031,19 @@ license = [
 ]
 homepage = "https://github.com/para-lipics/para-lipics/"
 
+[parcio-slides."0.2.0"]
+url = "https://packages.typst.org/preview/parcio-slides-0.2.0.tar.gz"
+hash = "sha256-xfTRwfnJjaHdr/HPCPFLXV9M/mgju8Yp9NvZeSgx0UI="
+typstDeps = [
+    "polylux_0_4_0",
+    "subpar_0_2_2",
+]
+description = "A simple polylux slide template for the ParCIO working group at OvGU Magdeburg"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/parcio/templates"
+
 [parcio-slides."0.1.2"]
 url = "https://packages.typst.org/preview/parcio-slides-0.1.2.tar.gz"
 hash = "sha256-N4I3HDS5GknShsJNDr3hWHXS2Fch4rewc6UWerDtkqc="
@@ -30627,6 +32083,19 @@ license = [
 ]
 homepage = "https://github.com/xkevio/parcio-typst/"
 
+[parcio-thesis."0.3.1"]
+url = "https://packages.typst.org/preview/parcio-thesis-0.3.1.tar.gz"
+hash = "sha256-OG7u8YhNRZn5fW09jlDgS11XYcZtRmZ6BoMRaUth1Uw="
+typstDeps = [
+    "drafting_0_2_2",
+    "subpar_0_2_2",
+]
+description = "A simple thesis template for the ParCIO working group at OvGU Magdeburg"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/parcio/templates"
+
 [parcio-thesis."0.3.0"]
 url = "https://packages.typst.org/preview/parcio-thesis-0.3.0.tar.gz"
 hash = "sha256-n/zBHyPaT0BBIe+6YBYhdOEUJUM5XxE2bjkPyaeNvGU="
@@ -30823,6 +32292,16 @@ license = [
 ]
 homepage = "https://github.com/Jollywatt/typst-parsely"
 
+[pasquino."0.1.0"]
+url = "https://packages.typst.org/preview/pasquino-0.1.0.tar.gz"
+hash = "sha256-X4YHtlmZA4OSyfUvzjhwi1ODvSMy4D9H9NCiJLt4r+g="
+typstDeps = []
+description = "Academic conference posters with themed gradients"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/camilo-zuluaga/pasquino"
+
 [patatrac."0.5.0"]
 url = "https://packages.typst.org/preview/patatrac-0.5.0.tar.gz"
 hash = "sha256-muCkMYjZVVBMWEZIQ7cToLtSalsT4EZvtQHJyQ+AQgY="
@@ -30835,6 +32314,18 @@ license = [
 ]
 homepage = "https://github.com/ZaninDavide/patatrac"
 
+[patstdlib."0.3.2"]
+url = "https://packages.typst.org/preview/patstdlib-0.3.2.tar.gz"
+hash = "sha256-BtOxMjT9Mytk8PDqt4KScL3Lksf/Dhn+87uAvJ7359Y="
+typstDeps = [
+    "algorithmic_1_0_7",
+]
+description = "Some standard pieces I find useful: fonts, subfigures, algorithms, labeled enums, etc"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/patstdlib"
+
 [patstdlib."0.3.1"]
 url = "https://packages.typst.org/preview/patstdlib-0.3.1.tar.gz"
 hash = "sha256-e7a8BoD5y8xbbcaCEmThUc1XCp907TPz8kRAXkJAJTg="
@@ -31504,6 +32995,19 @@ license = [
 ]
 homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
 
+[phonokit."0.5.12"]
+url = "https://packages.typst.org/preview/phonokit-0.5.12.tar.gz"
+hash = "sha256-ISt6wnql7vm/9reI/nphaB4ZtfthhczAIQKsGijfHGU="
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
 [phonokit."0.5.11"]
 url = "https://packages.typst.org/preview/phonokit-0.5.11.tar.gz"
 hash = "sha256-T7Xg3XTfxYa3PMl0ossVJ6mhI24F9S67nR0uo8zmqUc="
@@ -31907,6 +33411,18 @@ license = [
 ]
 homepage = "https://github.com/piotr-m-kuszewski/Pi_games_Typst"
 
+[piclabeler."0.1.0"]
+url = "https://packages.typst.org/preview/piclabeler-0.1.0.tar.gz"
+hash = "sha256-2PxJrieuTuAH4uWK+N4Jy9szMLBy0mEI7Nn88HTGcV0="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Annotate images with labels and arrows"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/marnicbar/piclabeler"
+
 [pigmentpedia."0.3.3"]
 url = "https://packages.typst.org/preview/pigmentpedia-0.3.3.tar.gz"
 hash = "sha256-xPFb9o+dHTfWvV0Hs1wuhcTniZH6SnsC0zPSwDcPayo="
@@ -32224,6 +33740,30 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[pivot."0.3.0"]
+url = "https://packages.typst.org/preview/pivot-0.3.0.tar.gz"
+hash = "sha256-N2fBhOjPTdFhxMxvUKAqYl6BckIBBKUeo/iWtLo2Np0="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw diagrams for Cyber Threat Intelligence (CTI) analysis"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/cybermallard/typst-pivot"
+
+[pivot."0.2.0"]
+url = "https://packages.typst.org/preview/pivot-0.2.0.tar.gz"
+hash = "sha256-JF0HMGAMJbSeyFaG7rPm0knzjMhf7j9b7MKc93x1xKA="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw diagrams for Cyber Threat Intelligence (CTI) analysis"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/cybermallard/typst-pivot"
+
 [pivot."0.1.0"]
 url = "https://packages.typst.org/preview/pivot-0.1.0.tar.gz"
 hash = "sha256-v9HEA7ab2OhF5WXY3Ry7D90/w2OTZOiPV7jo1etr3C0="
@@ -32268,6 +33808,22 @@ license = [
 ]
 homepage = "https://github.com/GiggleLiu/pixel-family"
 
+[pku-thesis-pass."0.1.0"]
+url = "https://packages.typst.org/preview/pku-thesis-pass-0.1.0.tar.gz"
+hash = "sha256-9LjOxXcw9O6ic9yw/VAAOOXs3cE2kgdr0Ht/2UJ/R0I="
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
 [placard."0.1.0"]
 url = "https://packages.typst.org/preview/placard-0.1.0.tar.gz"
 hash = "sha256-AtQqZg/abpIZeA67OigVL3vXkoUr4eRbmS7udVJHryY="
@@ -32738,6 +34294,16 @@ license = [
 ]
 homepage = "https://github.com/pacaunt/typst-presentate"
 
+[presio."0.2.2"]
+url = "https://packages.typst.org/preview/presio-0.2.2.tar.gz"
+hash = "sha256-LE6SNXHXf1wtVPyeIu0N2o55716KdkQjH77aTNYndr4="
+typstDeps = []
+description = "Attach speaker notes and embedded media to PDF slides for presio.xyz"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/benedict-armstrong/presio-typst-package"
+
 [presio."0.2.1"]
 url = "https://packages.typst.org/preview/presio-0.2.1.tar.gz"
 hash = "sha256-RI9CHcMsTuCjMNB2faiwHe29CTzdL5oi7SLNeJWFlmw="
@@ -32862,6 +34428,18 @@ license = [
 ]
 homepage = "https://github.com/simon-eller/primeone-typst"
 
+[prinzipien."0.1.3"]
+url = "https://packages.typst.org/preview/prinzipien-0.1.3.tar.gz"
+hash = "sha256-KIqyd28In1H1E9H1mXS4Kp9aje1fyIVWLo1Sv5wXkgg="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Present one message per slide, in the style of Doumont"
+license = [
+    "BSL-1.0",
+]
+homepage = "https://github.com/Entze/prinzipien"
+
 [prismath."0.1.0"]
 url = "https://packages.typst.org/preview/prismath-0.1.0.tar.gz"
 hash = "sha256-O7PaP1OUcba6j5MBMOmggdPAQDsQkJT5O8RgjP6qfjs="
@@ -32945,6 +34523,19 @@ license = [
 ]
 homepage = "https://github.com/Jac-Zac/project-isi-zac.git"
 
+[prometeu-thesis."1.1.0"]
+url = "https://packages.typst.org/preview/prometeu-thesis-1.1.0.tar.gz"
+hash = "sha256-sYe1HT+b7MljkwC8SKld8hCipM13YuuNJDxLttzb1+A="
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
 [prometeu-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/prometeu-thesis-1.0.0.tar.gz"
 hash = "sha256-BYP/zUu+22PBu7RD7pOE2zJJyX5GKCkjd1IwjVwStkk="
@@ -33006,6 +34597,22 @@ license = [
 ]
 homepage = "https://github.com/david-davies/typst-prooftree"
 
+[proteograph."0.2.4"]
+url = "https://packages.typst.org/preview/proteograph-0.2.4.tar.gz"
+hash = "sha256-m3vrkUGh6b87uTcOBS+wlizFv7AKzPxDcMQZ0+SFfSU="
+typstDeps = [
+    "codly_1_3_0",
+    "fletcher_0_5_8",
+    "lilaq_0_6_0",
+    "tidy_0_4_3",
+    "tiptoe_0_4_0",
+]
+description = "A package to visualise proteomics data"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/PAPPSO/proteograph"
+
 [proteograph."0.2.3"]
 url = "https://packages.typst.org/preview/proteograph-0.2.3.tar.gz"
 hash = "sha256-cwa/+WT8f9dV9CMTDYUv0Tr7y2zVk26h8y7/cA3QRBE="
@@ -33084,6 +34691,18 @@ license = [
 ]
 homepage = "https://codeberg.org/olangella/proteograph"
 
+[proxim."0.2.0"]
+url = "https://packages.typst.org/preview/proxim-0.2.0.tar.gz"
+hash = "sha256-SvlyEDKDlfIDEz30FmlQXRH8NIIkhAcnD/PygivabNk="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Labeled rectangular nodes and routed edges for drawing block diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Nils-TUD/typst-proxim"
+
 [proxim."0.1.0"]
 url = "https://packages.typst.org/preview/proxim-0.1.0.tar.gz"
 hash = "sha256-avByERcngeCsrfW8Z8m6Sk3d5cwhzzQAYomp7wyaz0I="
@@ -33545,6 +35164,20 @@ license = [
 ]
 homepage = "https://github.com/SchrodingerBlume/typst-quan"
 
+[quati-abnt."0.1.0"]
+url = "https://packages.typst.org/preview/quati-abnt-0.1.0.tar.gz"
+hash = "sha256-lZzLq3x/swaKOtzt61He5zTwtRr34TbGNm0qeXk9kgA="
+typstDeps = [
+    "equate_0_3_3",
+    "glossarium_0_5_10",
+    "subpar_0_2_2",
+]
+description = "Documents according to the Associação Brasileira de Normas Técnicas (ABNT"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/gabdumal/quati_abnt"
+
 [quati-abnt."0.0.4"]
 url = "https://packages.typst.org/preview/quati-abnt-0.0.4.tar.gz"
 hash = "sha256-Ein4k3taWzZ6D1E3UTGyM5YCfjrpDzF3mEyXc3cFajM="
@@ -33805,6 +35438,40 @@ license = [
 ]
 homepage = "https://github.com/artomweb/Quick-Sip-Typst-Template"
 
+[quick-vertex."0.1.1"]
+url = "https://packages.typst.org/preview/quick-vertex-0.1.1.tar.gz"
+hash = "sha256-2cb53ekOcuUBzimSs+w/I60KrPXG1htgPwWtSe0jXJo="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Feasible region plots for two-variable linear programming: bounded/unbounded regions, unique/multiple optima, level lines and gradient, with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/quick-vertex"
+
+[quick-vertex."0.1.0"]
+url = "https://packages.typst.org/preview/quick-vertex-0.1.0.tar.gz"
+hash = "sha256-WlW4wRqUNxShFDTf5bbAbGMpu8wEdbn4OlN8Y9KP7rc="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Feasible region plots for two-variable linear programming: bounded/unbounded regions, unique/multiple optima, level lines and gradient, with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/feasible-region"
+
+[quill."0.8.0"]
+url = "https://packages.typst.org/preview/quill-0.8.0.tar.gz"
+hash = "sha256-MqwcPI+CeckIKAcZddhg1WQXJ6tK1cX/AECAgsBP5oY="
+typstDeps = []
+description = "Effortlessly create quantum circuit diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/quill"
+
 [quill."0.7.3"]
 url = "https://packages.typst.org/preview/quill-0.7.3.tar.gz"
 hash = "sha256-2N2Yamy405nzfIXFokgs++OHBppiM1+fnp8d44lIrXw="
@@ -33923,6 +35590,16 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/quill"
 
+[quizforge."0.1.0"]
+url = "https://packages.typst.org/preview/quizforge-0.1.0.tar.gz"
+hash = "sha256-xCoMQkXuekmb/IbDmf51B8CCO+y4Iik6yFuA3s7lUdU="
+typstDeps = []
+description = "Randomized exam sets from one source: shuffle question and MCQ option order per set deterministically, with auto-generated answer keys and machine-readable grading metadata"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nipunbatra/quizforge"
+
 [quizst."0.3.2"]
 url = "https://packages.typst.org/preview/quizst-0.3.2.tar.gz"
 hash = "sha256-BuRNdEYQDtqIih+YYKzwP0VpMcRl0Sh8pueUn+b4fbc="
@@ -33971,6 +35648,32 @@ license = [
 ]
 homepage = "https://github.com/An-314/ratchet"
 
+[ratsch-bmim."0.4.1"]
+url = "https://packages.typst.org/preview/ratsch-bmim-0.4.1.tar.gz"
+hash = "sha256-dHHFhbPUmgILO4M2lz9QwsbHCKjXjGeJ/Q3iWKZnrjQ="
+typstDeps = [
+    "theorion_0_6_0",
+    "touying_0_7_4",
+]
+description = "Template for exams/exercises/labs/lectures/poster/reports/slides/workbooks by IACE/BMIM at UMIT TIROL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/umit-iace/typst-umit-tirol-bmim"
+
+[ratsch-bmim."0.4.0"]
+url = "https://packages.typst.org/preview/ratsch-bmim-0.4.0.tar.gz"
+hash = "sha256-9sAwNGkk1eTPXxb0ZUTUztoghFdExpobQZI1TjUc59U="
+typstDeps = [
+    "theorion_0_6_0",
+    "touying_0_7_4",
+]
+description = "Template for exams/exercises/labs/lectures/poster/reports/slides/workbooks by IACE/BMIM at UMIT TIROL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/umit-iace/typst-umit-tirol-bmim"
+
 [ratsch-bmim."0.3.0"]
 url = "https://packages.typst.org/preview/ratsch-bmim-0.3.0.tar.gz"
 hash = "sha256-tYSf6AIEbddl6SiZX+dq3Ba3cXM9rKUfbK3H45CuVkk="
@@ -34171,6 +35874,16 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_Lab_Report"
 
+[reprobe."0.1.0"]
+url = "https://packages.typst.org/preview/reprobe-0.1.0.tar.gz"
+hash = "sha256-IkpkZBQa0WTyESyECdsrZindwGxZbTGEc9A/ip1r86M="
+typstDeps = []
+description = "A two-column computer science technical report"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ih1d/reprobe"
+
 [resumania."1.0.0"]
 url = "https://packages.typst.org/preview/resumania-1.0.0.tar.gz"
 hash = "sha256-HD6QAPXdwA9lWpA1Je9VWznk+sHcQf6x6xbfP/ihZRQ="
@@ -34513,6 +36226,16 @@ license = [
 ]
 homepage = "https://github.com/ThatOneCalculator/riesketcher"
 
+[riichinator."0.1.1"]
+url = "https://packages.typst.org/preview/riichinator-0.1.1.tar.gz"
+hash = "sha256-+0oOqWaVxPv0pD8c2j1qxk1APKNxIDRkjl6+710HiG8="
+typstDeps = []
+description = "Riichi Mahjong hand and board state renderer"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hemisemidemipresent/riichinator"
+
 [riichinator."0.1.0"]
 url = "https://packages.typst.org/preview/riichinator-0.1.0.tar.gz"
 hash = "sha256-fslGd7ysBIWcen0FbPLBDh4THapeK0oFTxsA2U9sBy4="
@@ -34971,6 +36694,67 @@ license = [
 ]
 homepage = "https://gitlab.com/ashplasek/salsa-dip"
 
+[sang-math."1.0.4"]
+url = "https://packages.typst.org/preview/sang-math-1.0.4.tar.gz"
+hash = "sha256-uEVpZYwySkjLAfVFX9/KDD2yKwiwEnpEC7DUx5Bi0HY="
+typstDeps = [
+    "cetz_0_5_2",
+    "touying_0_7_4",
+]
+description = "Vietnamese high school math macros: sign/variation tables (BBT), multiple-choice (MCQ), geometry with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
+[sang-math."1.0.3"]
+url = "https://packages.typst.org/preview/sang-math-1.0.3.tar.gz"
+hash = "sha256-O9kYFxBiXvqDdwifdKMYtk0IEbtQiTC6/KC4dxLehnA="
+typstDeps = [
+    "cetz_0_5_2",
+    "touying_0_7_4",
+]
+description = "Vietnamese high school math macros: sign/variation tables (BBT), multiple-choice (MCQ), geometry with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
+[sang-math."1.0.2"]
+url = "https://packages.typst.org/preview/sang-math-1.0.2.tar.gz"
+hash = "sha256-vHL/al7tIvZuEaywhZz3o/PRnJEvVykUiRLGu+LcfYw="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Bộ macro Toán THPT: đề thi, sách/chuyên đề, BBT và hình học CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
+[sang-math."1.0.1"]
+url = "https://packages.typst.org/preview/sang-math-1.0.1.tar.gz"
+hash = "sha256-O7E5wWyPRaP4tElLCfjpve0CvPjFPggs5ilpdm/37Yo="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Bộ macro Toán THPT: đề thi, sách/chuyên đề, BBT và hình học CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
+[sang-math."1.0.0"]
+url = "https://packages.typst.org/preview/sang-math-1.0.0.tar.gz"
+hash = "sha256-4HQ+M90NWrixUAInGQEkF9q9uVPlHFVi6d+TN0C58xo="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A comprehensive toolkit for typesetting high school mathematics (Vietnamese curriculum) – variations, sign tables, multiple choice, exams, and CeTZ geometry"
+license = [
+    "MIT",
+]
+
 [sano-presentation-template."1.0.0"]
 url = "https://packages.typst.org/preview/sano-presentation-template-1.0.0.tar.gz"
 hash = "sha256-RJGql4AhJal3CzuJi1Jgh19+wIIy2WM98xZjkAE2TKA="
@@ -35039,6 +36823,18 @@ license = [
 ]
 homepage = "https://github.com/T1mVo/scarif"
 
+[scenery."0.1.0"]
+url = "https://packages.typst.org/preview/scenery-0.1.0.tar.gz"
+hash = "sha256-OyDkdUpfN2yZXuH4ezbQXx2WDAYfxs8267Fr95D+tLk="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Render depth-sorted 2D and 3D scenes with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/scenery"
+
 [scholarly-epfl-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/scholarly-epfl-thesis-0.2.0.tar.gz"
 hash = "sha256-9TEz/jV7P1edbqYIlQoZ4581sK4UBQMpn3oZWlxtwxg="
@@ -36004,6 +37800,16 @@ license = [
 ]
 homepage = "https://github.com/MLNW/typst-packages"
 
+[sertyp."0.1.5"]
+url = "https://packages.typst.org/preview/sertyp-0.1.5.tar.gz"
+hash = "sha256-cCXMbka+nxsYHECdazJdmjin9mskD0LFckgNL0nEsTs="
+typstDeps = []
+description = "Serialization and deserialization of most Typst types into sertyp CBOR format: This includes markup, math, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uhrendoktor/sertyp"
+
 [sertyp."0.1.4"]
 url = "https://packages.typst.org/preview/sertyp-0.1.4.tar.gz"
 hash = "sha256-46z3xiSEM2CpGRRb/rbH68KbuTqPsIKC91g5KL+JWw8="
@@ -36259,6 +38065,18 @@ license = [
 ]
 homepage = "https://github.com/Hyperrick/typst-sheetwise"
 
+[shiroa."0.4.0"]
+url = "https://packages.typst.org/preview/shiroa-0.4.0.tar.gz"
+hash = "sha256-SNGR32BJkjhtruBCv7qgKXfUMU1tVkZkFtKXdOjGdTE="
+typstDeps = [
+    "based_0_2_0",
+]
+description = "A simple tool for creating modern online books"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/shiroa"
+
 [shiroa."0.3.1"]
 url = "https://packages.typst.org/preview/shiroa-0.3.1.tar.gz"
 hash = "sha256-6VKLMKKWj5ZWQrDmcR7jt9S4P4wtPueFu5FhO2dD5PQ="
@@ -36353,6 +38171,18 @@ license = [
 ]
 homepage = "https://github.com/Myriad-Dreamin/shiroa"
 
+[shiroa-mdbook."0.4.0"]
+url = "https://packages.typst.org/preview/shiroa-mdbook-0.4.0.tar.gz"
+hash = "sha256-YpToP6IEor+aP1GkYpKJV2I1WX82P9I+EkEH1ms/0D0="
+typstDeps = [
+    "shiroa_0_4_0",
+]
+description = "The mdbook theme is a modern, responsive theme for Shiroa, inspired by the mdbook"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/shiroa"
+
 [shiroa-mdbook."0.3.1"]
 url = "https://packages.typst.org/preview/shiroa-mdbook-0.3.1.tar.gz"
 hash = "sha256-VMOGjXY9fAxRPlfM7HR5OpuzMY1Q+gCt9L/zvkwmj9E="
@@ -36377,6 +38207,18 @@ license = [
 ]
 homepage = "https://github.com/Myriad-Dreamin/shiroa"
 
+[shiroa-starlight."0.4.0"]
+url = "https://packages.typst.org/preview/shiroa-starlight-0.4.0.tar.gz"
+hash = "sha256-CxtBYEMH3cIIkMT+eKIz7qCmhLWAHfHEPCL3W6w9MaE="
+typstDeps = [
+    "shiroa_0_4_0",
+]
+description = "The starlight theme is a modern, responsive theme for Shiroa, inspired by the Astro Starlight"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/shiroa"
+
 [shiroa-starlight."0.3.1"]
 url = "https://packages.typst.org/preview/shiroa-starlight-0.3.1.tar.gz"
 hash = "sha256-RLhpoVb1Bd2ACvF7sPqMG8o7gHw3krVaAMQQ77BJ9DA="
@@ -36552,6 +38394,18 @@ license = [
     "MIT",
 ]
 
+[shuimu-touying."0.4.1"]
+url = "https://packages.typst.org/preview/shuimu-touying-0.4.1.tar.gz"
+hash = "sha256-CT5feWSyZuIk57L8TDK0PsvRE4xgRA2ZV7aIJ8mowh8="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A clean, Beamer-style presentation template for Tsinghua University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JSB-Unscarred/shuimu-touying"
+
 [shuimu-touying."0.4.0"]
 url = "https://packages.typst.org/preview/shuimu-touying-0.4.0.tar.gz"
 hash = "sha256-zlmw1Y6ycGm22pnOqNULFVZ3trJk/g0/83V5V72atLQ="
@@ -36850,6 +38704,26 @@ license = [
 ]
 homepage = "https://github.com/OverflowCat/sigfig"
 
+[signal-resume."0.1.0"]
+url = "https://packages.typst.org/preview/signal-resume-0.1.0.tar.gz"
+hash = "sha256-DpOvNNa1H7oVci59tDbaEeLdHz1lI+xi3FdHF8Jvjik="
+typstDeps = []
+description = "Evidence-focused resumes built for reliable ATS parsing"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DavidSasson22/david-resume-template"
+
+[silky-letter-insa."0.2.3"]
+url = "https://packages.typst.org/preview/silky-letter-insa-0.2.3.tar.gz"
+hash = "sha256-F8JebzpgCSOY6BwSzZdI7+JZwBvbcfcaFi6Gd3YlUZY="
+typstDeps = []
+description = "A template made for letters and short documents of INSA, a French engineering school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SkytAsul/INSA-Typst-Template"
+
 [silky-letter-insa."0.2.2"]
 url = "https://packages.typst.org/preview/silky-letter-insa-0.2.2.tar.gz"
 hash = "sha256-ruLgBs2EJfNGuPQJjRxdwr4mmJzBfsy8xFpAXG75tgM="
@@ -36890,6 +38764,16 @@ license = [
 ]
 homepage = "https://github.com/SkytAsul/INSA-Typst-Template"
 
+[silky-report-insa."0.5.3"]
+url = "https://packages.typst.org/preview/silky-report-insa-0.5.3.tar.gz"
+hash = "sha256-mYl1fdOF8eLO9/d2qHEjMcIbP/niHisTB9sALDZ6iSk="
+typstDeps = []
+description = "A template made for reports and other documents of INSA, a French engineering school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SkytAsul/INSA-Typst-Template"
+
 [silky-report-insa."0.5.2"]
 url = "https://packages.typst.org/preview/silky-report-insa-0.5.2.tar.gz"
 hash = "sha256-Mr+8YvChHTKny7YZJ9s9dhYIs/7X1RBLm5o0IjIJzug="
@@ -36980,6 +38864,18 @@ license = [
 ]
 homepage = "https://github.com/SkytAsul/INSA-Typst-Template"
 
+[silky-slides-insa."0.2.0"]
+url = "https://packages.typst.org/preview/silky-slides-insa-0.2.0.tar.gz"
+hash = "sha256-h2j726AuPeWNjhKPk1mIGA39IUtUBrisKDKjNsfYwOU="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A template made for presentations of INSA, a French engineering school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SkytAsul/INSA-Typst-Template"
+
 [silky-slides-insa."0.1.1"]
 url = "https://packages.typst.org/preview/silky-slides-insa-0.1.1.tar.gz"
 hash = "sha256-BqE3dTunGJHLeOsCSqtzAYOLXTdyfLVK38NAyJCqeSk="
@@ -37219,6 +39115,40 @@ license = [
 ]
 homepage = "https://github.com/torsteinnh/simple-ntnu-report"
 
+[simple-nwu-year-paper."0.1.0"]
+url = "https://packages.typst.org/preview/simple-nwu-year-paper-0.1.0.tar.gz"
+hash = "sha256-roh5dmIM5G9Ej+8lub/mHOYN0oJSkTuHBYVG181lNRY="
+typstDeps = []
+description = "西北大学学年论文。 | Northwest University (China) Academic Year Paper"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Easecond/nwu-academic-year-paper"
+
+[simple-plot."1.0.0"]
+url = "https://packages.typst.org/preview/simple-plot-1.0.0.tar.gz"
+hash = "sha256-NixWVWCwUxjlTkZZISogVeKuPqOTLqV1AgY2EIajwbs="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Simple, pgfplots-like function plotting for math and science"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-simple-plot"
+
+[simple-plot."0.9.1"]
+url = "https://packages.typst.org/preview/simple-plot-0.9.1.tar.gz"
+hash = "sha256-C/Rr4NvPaFFATQRl78cO3R0UU3KhnJZxf8z3cRE8Oks="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Simple, pgfplots-like function plotting for math and science"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-simple-plot"
+
 [simple-plot."0.9.0"]
 url = "https://packages.typst.org/preview/simple-plot-0.9.0.tar.gz"
 hash = "sha256-DlDIXdvnHVCugeyIhuseHpqnT6ew3uetMwGJ6HLViYU="
@@ -38162,6 +40092,24 @@ license = [
 ]
 homepage = "https://github.com/YouXam/soviet-matrix"
 
+[spicky."0.1.0"]
+url = "https://packages.typst.org/preview/spicky-0.1.0.tar.gz"
+hash = "sha256-BnQ2WpntyXtlDrFAySi9P0XgqVUbesAovrOVM8m1S94="
+typstDeps = [
+    "finite_0_5_1",
+    "fletcher_0_5_8",
+    "lilaq_0_6_0",
+    "lovelace_0_3_1",
+    "showybox_2_0_4",
+    "syntree_0_3_1",
+    "tablem_0_3_0",
+]
+description = "Package with definitions and quality of life imports for simple cheatsheet template"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/bfeitknecht/spicky"
+
 [splash."0.5.0"]
 url = "https://packages.typst.org/preview/splash-0.5.0.tar.gz"
 hash = "sha256-gqujm+2U5ufCNeSzBzLtdzCNcg/fMx7Si2jOdavc4y4="
@@ -38273,6 +40221,21 @@ license = [
 ]
 homepage = "https://github.com/TimeTravelPenguin/spryst"
 
+[ssrn-scribe."0.10.0"]
+url = "https://packages.typst.org/preview/ssrn-scribe-0.10.0.tar.gz"
+hash = "sha256-8Sepz36R/amoAaztaKssaWmGziLQSE4JkG/BIyJNjxI="
+typstDeps = [
+    "cetz_0_5_2",
+    "great-theorems_0_1_2",
+    "rich-counters_0_2_2",
+    "tablem_0_3_0",
+    "tablex_0_0_9",
+]
+description = "A clean, modern academic working-paper template for SSRN and general research drafts"
+license = [
+    "MIT",
+]
+
 [ssrn-scribe."0.9.1"]
 url = "https://packages.typst.org/preview/ssrn-scribe-0.9.1.tar.gz"
 hash = "sha256-RnkBzSVXeDqaX4UnsMp3LsOykgLydHPnxx3xMwLLiMU="
@@ -38379,6 +40342,16 @@ license = [
 ]
 homepage = "https://github.com/aarquelle/stagehand"
 
+[stair-division."0.1.0"]
+url = "https://packages.typst.org/preview/stair-division-0.1.0.tar.gz"
+hash = "sha256-NLRbRLajPf0M2kBFRRdmSH0GyQHpPtBqLwalBQUErVs="
+typstDeps = []
+description = "Synthetic division (Ruffini's rule) tableaux: the three-row division box and the stacked factorization staircase. Computes the arithmetic and draws it, no dependencies"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/ruffini"
+
 [starchy-junia."0.2.0"]
 url = "https://packages.typst.org/preview/starchy-junia-0.2.0.tar.gz"
 hash = "sha256-oZnMx0NzEMRmNCogZZHS1AWEWnKjkgmwQ7mvqVAa9ng="
@@ -38584,6 +40557,61 @@ license = [
 ]
 homepage = "https://github.com/Riley719/typst-statementsp"
 
+[staunton."1.0.0"]
+url = "https://packages.typst.org/preview/staunton-1.0.0.tar.gz"
+hash = "sha256-qa/NZMDYDi9f+au/tL5vSbW+/+9LIlHqBgbSoVhinY8="
+typstDeps = []
+description = "Chess publishing: boards, FEN/PGN diagrams, tables, outlines"
+license = [
+    "MIT",
+    "GPL-2.0-or-later",
+]
+homepage = "https://github.com/ndg6/staunton"
+
+[staunton."0.3.0"]
+url = "https://packages.typst.org/preview/staunton-0.3.0.tar.gz"
+hash = "sha256-Pcb2AdbinwCdMG9GINF25vDDu6V3NwvJRppDQpscQfk="
+typstDeps = []
+description = "Chess publishing: boards, FEN/PGN diagrams, tables, outlines"
+license = [
+    "MIT",
+    "GPL-2.0-or-later",
+]
+homepage = "https://github.com/ndg6/staunton"
+
+[staunton."0.2.2"]
+url = "https://packages.typst.org/preview/staunton-0.2.2.tar.gz"
+hash = "sha256-0e9f44ZvZQife+KZ0W28/FkKiIBdsFaOdDxSHEcxF0M="
+typstDeps = []
+description = "Chess publishing: boards, FEN/PGN diagrams, tables, outlines"
+license = [
+    "MIT",
+    "GPL-2.0-or-later",
+]
+homepage = "https://github.com/ndg6/staunton"
+
+[staunton."0.2.1"]
+url = "https://packages.typst.org/preview/staunton-0.2.1.tar.gz"
+hash = "sha256-DzGTPflNeCoe7lo2OYLxgkDLe6jFmLm+Shd2K/H5c+A="
+typstDeps = []
+description = "Chess publishing: boards, FEN/PGN diagrams, tables, outlines"
+license = [
+    "MIT",
+    "GPL-2.0-or-later",
+]
+homepage = "https://github.com/ndg6/staunton"
+
+[staunton."0.1.0"]
+url = "https://packages.typst.org/preview/staunton-0.1.0.tar.gz"
+hash = "sha256-NmXY6aGhduFIPMypVWDqziTSTDxCVOfj0tv22rOEMPo="
+typstDeps = []
+description = "Chess publishing: boards, FEN/PGN diagrams, tables, outlines"
+license = [
+    "MIT",
+    "GPL-2.0-or-later",
+]
+homepage = "https://github.com/ndg6/staunton"
+
 [staves."0.1.0"]
 url = "https://packages.typst.org/preview/staves-0.1.0.tar.gz"
 hash = "sha256-lA6Sh712z5wIUziPNOIsUEJqDij98eKUW/RLznNlDhA="
@@ -38755,6 +40783,21 @@ license = [
 ]
 homepage = "https://github.com/barnaby2002/strath-mae-interimst"
 
+[strict-modern-uestc-thesis."2.0.0"]
+url = "https://packages.typst.org/preview/strict-modern-uestc-thesis-2.0.0.tar.gz"
+hash = "sha256-c8Phq5lDoMilJ/SOeD6eF81qEwK+2mqqLpNzQTchxDc="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "cjk-spacer_0_2_0",
+    "cuti_0_3_0",
+    "theoretic_0_2_0",
+]
+description = "电子科技大学本科/硕士/博士学位论文模板，已有学术博士论文使用此模板提交。A template for UESTC (University of Electronic Science and Technology of China) bachelor's/master's/doctoral degree theses; an academic doctoral thesis has been submitted using this template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/uestc-typst/thesis-template"
+
 [structogrammer."0.1.2"]
 url = "https://packages.typst.org/preview/structogrammer-0.1.2.tar.gz"
 hash = "sha256-q0/P9yStQHs2dQDT820EfLUHMtu0pdIgFa9xn+dLtnM="
@@ -39388,6 +41431,21 @@ license = [
 ]
 homepage = "https://github.com/DannySeidel/typst-dhbw-template"
 
+[supercharged-hm."1.1.0"]
+url = "https://packages.typst.org/preview/supercharged-hm-1.1.0.tar.gz"
+hash = "sha256-DkHxqJkm5f4mtbA/vJ0lxZzccUyIF12Xag4Ov5RwQQk="
+typstDeps = [
+    "codelst_2_0_2",
+    "drafting_0_2_2",
+    "glossarium_0_5_10",
+    "linguify_0_5_0",
+]
+description = "Unofficial Template for Munich University of Applied Sciences (HM"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/FelixSchladt/supercharged-hm"
+
 [supercharged-hm."1.0.0"]
 url = "https://packages.typst.org/preview/supercharged-hm-1.0.0.tar.gz"
 hash = "sha256-MZIUmgez6AYrNABhMrcPA9m4ApKrq936OHlxk1p86Kg="
@@ -40121,6 +42179,36 @@ license = [
     "MIT-0",
 ]
 
+[taskize."0.2.8"]
+url = "https://packages.typst.org/preview/taskize-0.2.8.tar.gz"
+hash = "sha256-yM/CiMokvSNTMtTNZVy1BQVIdj8sq1og36k4gX7SBRQ="
+typstDeps = []
+description = "Horizontal and vertical columned lists for exercises and tasks, similar to LaTeX's tasks package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-taskize"
+
+[taskize."0.2.7"]
+url = "https://packages.typst.org/preview/taskize-0.2.7.tar.gz"
+hash = "sha256-Dn+lQFh2tkNi5zEXmZoF/XIsq26eQHw9YYIRfGvTwDQ="
+typstDeps = []
+description = "Horizontal and vertical columned lists for exercises and tasks, similar to LaTeX's tasks package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-taskize"
+
+[taskize."0.2.6"]
+url = "https://packages.typst.org/preview/taskize-0.2.6.tar.gz"
+hash = "sha256-F+dZ6XC1XKeujm5sRWuvB7uxgDUDOqwsVFYibjZvBSE="
+typstDeps = []
+description = "Horizontal and vertical columned lists for exercises and tasks, similar to LaTeX's tasks package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-taskize"
+
 [taskize."0.2.5"]
 url = "https://packages.typst.org/preview/taskize-0.2.5.tar.gz"
 hash = "sha256-H+xE0HTlOgOt9+93e4ClQmAMxK2QhHv+MSbfWACqwMI="
@@ -40343,6 +42431,18 @@ license = [
 ]
 homepage = "https://github.com/tshort/tblr"
 
+[tcdm."0.0.3"]
+url = "https://packages.typst.org/preview/tcdm-0.0.3.tar.gz"
+hash = "sha256-s0um1oXydl9zKaJKOEqvNiDYQ/rliHG00sqK93Dnr4g="
+typstDeps = [
+    "cmarker_0_1_10",
+]
+description = "HTML generator for best-of lists, especially Best of Typst (TCDM"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/YDX-2147483647/best-of-typst"
+
 [tcdm."0.0.2"]
 url = "https://packages.typst.org/preview/tcdm-0.0.2.tar.gz"
 hash = "sha256-1OtK0wkrd6sUAR4jXrAqzoWxmOUb/mAxVeDV4Qpsqww="
@@ -40367,6 +42467,30 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/best-of-typst"
 
+[tdtr."0.6.1"]
+url = "https://packages.typst.org/preview/tdtr-0.6.1.tar.gz"
+hash = "sha256-GMQ+kYX5sXI5kRTGqKXuNNuOAadxchdLUdIEy70k4Y0="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
+[tdtr."0.6.0"]
+url = "https://packages.typst.org/preview/tdtr-0.6.0.tar.gz"
+hash = "sha256-J2NlcBB34LzUNmMklGXdCMu23seMN+x0s0RXBAEvwmk="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
 [tdtr."0.5.5"]
 url = "https://packages.typst.org/preview/tdtr-0.5.5.tar.gz"
 hash = "sha256-SM3QlgwakNDDa8jZhhqaKjlREgmTOqIT3ON/4geQ8fo="
@@ -40654,6 +42778,32 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/text-dirr"
 
+[tfgei."0.2.1"]
+url = "https://packages.typst.org/preview/tfgei-0.2.1.tar.gz"
+hash = "sha256-OmCEPM2U/3pvKuXtEMFOKWjG7zMze6iZ/PLy8HvGWHg="
+typstDeps = [
+    "physica_0_9_8",
+    "unify_0_8_1",
+]
+description = "Template for making final degree projects in the Computer Science degree at ESEI (University of Vigo"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Kioraga/TFGEI"
+
+[tfgei."0.2.0"]
+url = "https://packages.typst.org/preview/tfgei-0.2.0.tar.gz"
+hash = "sha256-Zbs10eMN1O/Q3Iz1X44RuQF72c82ktSsyLrOeU686Y8="
+typstDeps = [
+    "physica_0_9_8",
+    "unify_0_8_1",
+]
+description = "Template for making final degree projects in the Computer Science degree at ESEI (University of Vigo"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Kioraga/TFGEI"
+
 [tfgei."0.1.2"]
 url = "https://packages.typst.org/preview/tfgei-0.1.2.tar.gz"
 hash = "sha256-eW0AZ40L9IcQTsj6hSqNuSqukouI5Mb4FrjY8ctxPrQ="
@@ -40958,6 +43108,26 @@ license = [
 ]
 homepage = "https://github.com/Danila-Bain/typst-theorems"
 
+[theoframe."0.1.0"]
+url = "https://packages.typst.org/preview/theoframe-0.1.0.tar.gz"
+hash = "sha256-e7YuwdLiP3wKbln/w8XOScyQiP6CEXwVsQXyIeMpue0="
+typstDeps = []
+description = "It's a mini Theorem Environments that is very easy to use"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/typst-theoframe"
+
+[theoretic."0.4.0"]
+url = "https://packages.typst.org/preview/theoretic-0.4.0.tar.gz"
+hash = "sha256-sJ0/OaHYclWU4RLCKGxAoI6QSHg6oMAwEl964/l9Drk="
+typstDeps = []
+description = "Opinionated tool to typeset theorems, lemmas and such"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nleanba/typst-theoretic"
+
 [theoretic."0.3.1"]
 url = "https://packages.typst.org/preview/theoretic-0.3.1.tar.gz"
 hash = "sha256-IHytoY8JcCHWJskFxnCfmgAvxx0OLt/NU6rHuPXqEWE="
@@ -41251,6 +43421,18 @@ license = [
 ]
 homepage = "https://github.com/Jzzzi/slide-thu"
 
+[thwildau-telematics."0.1.1"]
+url = "https://packages.typst.org/preview/thwildau-telematics-0.1.1.tar.gz"
+hash = "sha256-HBAxlQcMbm5shfhsrL/x57WSUrIDNZtBKdCOc62CF2Q="
+typstDeps = [
+    "hydra_0_6_3",
+]
+description = "Thesis for telematics students at the Technische Hochschule Wildau"
+license = [
+    "MIT",
+]
+homepage = "https://git.th-wildau.de/cabe7261/typst-thwildau-thesis"
+
 [thwildau-telematics."0.1.0"]
 url = "https://packages.typst.org/preview/thwildau-telematics-0.1.0.tar.gz"
 hash = "sha256-F6VoY6JxTGV8NQA9fkycJH8YX1j6Fs/AQCn6cdDr1pU="
@@ -41422,6 +43604,16 @@ license = [
     "MIT",
 ]
 
+[tiefcars."0.2.1"]
+url = "https://packages.typst.org/preview/tiefcars-0.2.1.tar.gz"
+hash = "sha256-wC3YEHsCUWLbAXOqM2HUrIyytD/MZkExCjW5aq4qVhs="
+typstDeps = []
+description = "An LCARS-inspired layouting system"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tiefseetauchner/TiefCARS"
+
 [tiefcars."0.2.0"]
 url = "https://packages.typst.org/preview/tiefcars-0.2.0.tar.gz"
 hash = "sha256-cWomBJaIKVi5k+QHQR8t3SGsTu8qYblciqM7exG8ZV4="
@@ -41440,6 +43632,20 @@ license = [
     "MIT",
 ]
 
+[tieffiction."0.2.1"]
+url = "https://packages.typst.org/preview/tieffiction-0.2.1.tar.gz"
+hash = "sha256-C3JUT7MsNKpFgfVQjZAkcI/qcgj9MKr1Wxlr18OOXLs="
+typstDeps = [
+    "ccicons_1_0_1",
+    "tiaoma_0_3_0",
+    "tieflang_0_1_0",
+]
+description = "A simple book template for fiction"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tiefseetauchner/TiefFiction"
+
 [tieffiction."0.2.0"]
 url = "https://packages.typst.org/preview/tieffiction-0.2.0.tar.gz"
 hash = "sha256-xUf3jPTOod2HlpzP3zf7NlXwmERgRKIaZL/HsuJGwUI="
@@ -41476,6 +43682,19 @@ license = [
 ]
 homepage = "https://github.com/Tiefseetauchner/TiefLang"
 
+[tiefletter."0.2.2"]
+url = "https://packages.typst.org/preview/tiefletter-0.2.2.tar.gz"
+hash = "sha256-CND3JRJRPM5pVutihADp/c1rRJqKQ5XMA3Xs4SFMQCk="
+typstDeps = [
+    "tiaoma_0_3_0",
+    "tieflang_0_1_0",
+]
+description = "Invoice and offer template for Austrian freelancers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tiefseetauchner/TiefLetter"
+
 [tiefletter."0.2.1"]
 url = "https://packages.typst.org/preview/tiefletter-0.2.1.tar.gz"
 hash = "sha256-72g9jG6FnK8zqCupPnUwpu6JW488UoI1+NFCCZvNqVc="
@@ -41544,6 +43763,16 @@ license = [
     "MIT",
 ]
 
+[tieflied."0.2.2"]
+url = "https://packages.typst.org/preview/tieflied-0.2.2.tar.gz"
+hash = "sha256-xOJ/sLDjM8/pKu9duiCLV0QDr0xI0xIDs4d14eaJHpE="
+typstDeps = []
+description = "Song book template (Liederbuch"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tiefseetauchner/TiefLied"
+
 [tieflied."0.2.1"]
 url = "https://packages.typst.org/preview/tieflied-0.2.1.tar.gz"
 hash = "sha256-sJq0pREPKgsqvKbtG5r9oQNIGzcIK1+7XMFn4aig9w4="
@@ -41593,6 +43822,16 @@ license = [
 ]
 homepage = "https://github.com/bastienvoirin/tierpist"
 
+[timble."1.2.0"]
+url = "https://packages.typst.org/preview/timble-1.2.0.tar.gz"
+hash = "sha256-605yW4I0oVa5hqBMAsouJeQUrfDOawUsfu6/5yj2kfI="
+typstDeps = []
+description = "Draw and style precise time tables with ease"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/timble"
+
 [timble."1.1.0"]
 url = "https://packages.typst.org/preview/timble-1.1.0.tar.gz"
 hash = "sha256-3XilfLpCbdr/VnxhKAdcbYxk6i8Q6jfuGtTDMjo3IQA="
@@ -42993,6 +45232,18 @@ license = [
 ]
 homepage = "https://github.com/klnsdr/touying-htwk-stripes"
 
+[touying-liu-nyckel."0.1.0"]
+url = "https://packages.typst.org/preview/touying-liu-nyckel-0.1.0.tar.gz"
+hash = "sha256-K6zoKA0uYKQL9ZCQUfTXn3yXF9J+TZnJPdWTRSB/Ewc="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A Simple Touying Theme for LiU (Linköping University, Sweden) branded slides"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.liu.se/erifr93/touying-liu-nyckel"
+
 [touying-matcha."0.1.0"]
 url = "https://packages.typst.org/preview/touying-matcha-0.1.0.tar.gz"
 hash = "sha256-6b5lmQHCsk4B1l4Umm9lWnlK+5AGrT1BFYBjLkNwPJA="
@@ -43934,6 +46185,26 @@ license = [
 ]
 homepage = "https://github.com/ThumusLive/truthfy"
 
+[tschich."0.2.0"]
+url = "https://packages.typst.org/preview/tschich-0.2.0.tar.gz"
+hash = "sha256-+g4fi4tI6OJaTSA9g1DqwlMgJubDLP/N/X0XNZarVfs="
+typstDeps = []
+description = "Perfect proportions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/switchlex/tschich"
+
+[tschich."0.1.0"]
+url = "https://packages.typst.org/preview/tschich-0.1.0.tar.gz"
+hash = "sha256-S+a42IoTPve51FBkibbY++zAcBGXtX9mn8GzZhOVbGk="
+typstDeps = []
+description = "Perfect proportions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/switchlex/tschich"
+
 [tsinswreng-auto-heading."0.1.0"]
 url = "https://packages.typst.org/preview/tsinswreng-auto-heading-0.1.0.tar.gz"
 hash = "sha256-ZC1KrkNudcfIDCL156X3anzf6pMjTgFf3280WOwGDWU="
@@ -44476,6 +46747,19 @@ license = [
 ]
 homepage = "https://github.com/CrossDark/TwilightBook/"
 
+[tybloch."0.1.0"]
+url = "https://packages.typst.org/preview/tybloch-0.1.0.tar.gz"
+hash = "sha256-CPq4qC+DvpIdSAJrvtRYaTBBiucXmoNH7eSMIzgDsfM="
+typstDeps = [
+    "cetz_0_5_2",
+    "physica_0_9_8",
+]
+description = "An easy way to plot states on a Bloch sphere"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/yalap13/tybloch.git"
+
 [tyipa."0.1.1"]
 url = "https://packages.typst.org/preview/tyipa-0.1.1.tar.gz"
 hash = "sha256-ctHkuW5ydIZdmt33t3NRSIyhZRuhampw8bz0DFvdDyU="
@@ -44536,6 +46820,18 @@ license = [
 ]
 homepage = "https://github.com/rice8y/typarium"
 
+[typart."0.1.1"]
+url = "https://packages.typst.org/preview/typart-0.1.1.tar.gz"
+hash = "sha256-4D4XiDhTjPgvWvjoDYrdfMZxvVG5xhJMspvOOUrnxaw="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Diagram library for posters and presentations"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/CRAG666/typart"
+
 [typart."0.1.0"]
 url = "https://packages.typst.org/preview/typart-0.1.0.tar.gz"
 hash = "sha256-MywHvYO7E/X6/Ig79yWGKg+hhNv0/8MT/3gIespsBfw="
@@ -44598,6 +46894,220 @@ license = [
 ]
 homepage = "https://github.com/freundTech/typst-typearea"
 
+[typed-dsa."0.5.1"]
+url = "https://packages.typst.org/preview/typed-dsa-0.5.1.tar.gz"
+hash = "sha256-DpE4tY9wZi7bHApSrItzazAzMslb3XJAwVgyLsz60ZI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure and algorithm diagrams with operation transitions and teaching traces"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
+[typed-dsa."0.5.0"]
+url = "https://packages.typst.org/preview/typed-dsa-0.5.0.tar.gz"
+hash = "sha256-oyNVgw3I3SvH9YaFs1yjNUQK7tBXX1mpZgsnf+Fx3vU="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure and algorithm diagrams with operation transitions and teaching traces"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
+[typed-dsa."0.4.0"]
+url = "https://packages.typst.org/preview/typed-dsa-0.4.0.tar.gz"
+hash = "sha256-XW4cIkJ4LNoyp6oyD79GYa/7cEfPCDZ70df0cSIYQIY="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure and algorithm diagrams with operation transitions and teaching traces"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
+[typed-dsa."0.3.1"]
+url = "https://packages.typst.org/preview/typed-dsa-0.3.1.tar.gz"
+hash = "sha256-xKMARAwxbVFxlNpItnAgl1yehrP4kcCTmGFweJriJOk="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure and algorithm diagrams with operation transitions and teaching traces"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
+[typed-dsa."0.3.0"]
+url = "https://packages.typst.org/preview/typed-dsa-0.3.0.tar.gz"
+hash = "sha256-FjteUjKS9fTPKK2sxRFYqkJRHPJkVyQ2yO7vqWds5zI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure and algorithm diagrams with operation transitions and teaching traces"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
+[typed-dsa."0.2.0"]
+url = "https://packages.typst.org/preview/typed-dsa-0.2.0.tar.gz"
+hash = "sha256-EbaZwceFEwSwAX+8EM35QVCENq2PJQCTfozR5imIt5w="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure diagrams (BST, AVL, linked lists, stacks, queues) with before/after operation transitions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
+[typed-dsa."0.1.0"]
+url = "https://packages.typst.org/preview/typed-dsa-0.1.0.tar.gz"
+hash = "sha256-UPkzPGFLX+Y4e/WS4KYeMNRcXyF7b25Glic4ONABsdc="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure diagrams (BST, AVL, linked lists, stacks, queues) with before/after operation transitions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
+[typed-scores."0.2.0"]
+url = "https://packages.typst.org/preview/typed-scores-0.2.0.tar.gz"
+hash = "sha256-UwDe0gvc9TeF4Pb8Q8G20sBuiOMWk14a1N08Qa3/fLk="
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
+[typed-scores."0.1.0"]
+url = "https://packages.typst.org/preview/typed-scores-0.1.0.tar.gz"
+hash = "sha256-WfXADbSpGO+Ogh4IbN/+YQ50K9c175lb1GHZTA4fmDw="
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
+[typed-smiles."0.10.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.10.0.tar.gz"
+hash = "sha256-0Md6sYgKjNgORhrbelYoEAOZWwDvi2eIl8L9Q35PO8g="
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
+[typed-smiles."0.9.1"]
+url = "https://packages.typst.org/preview/typed-smiles-0.9.1.tar.gz"
+hash = "sha256-zSJDFYom2trLc7IcwCycv3+OWqM3wXiC32tEgZBmiZk="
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
+[typed-smiles."0.9.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.9.0.tar.gz"
+hash = "sha256-KJB7vCIqd8GwBQ3Agj24YarSogEBnMOksxQtFqtEL64="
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
+[typed-smiles."0.8.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.8.0.tar.gz"
+hash = "sha256-kjGetVx1+7ChLUIXxBRc+2hmSkSkBOohALOPxaJ8fAI="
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
+[typed-smiles."0.7.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.7.0.tar.gz"
+hash = "sha256-64Q9F2vz/nFWIjXk2AzKCXULA+ZS+QA4WRIVFpKELnc="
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
+[typed-smiles."0.6.1"]
+url = "https://packages.typst.org/preview/typed-smiles-0.6.1.tar.gz"
+hash = "sha256-lH8c/UgusAop2tNwmjLfjwGXRhQ/LBRG0vTduBTkIPM="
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
+[typed-smiles."0.6.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.6.0.tar.gz"
+hash = "sha256-NfCpcps5A+2azrZIexcjcG+i1LamGjY/NH++tIdQlf4="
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
+[typed-smiles."0.5.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.5.0.tar.gz"
+hash = "sha256-l76+YvnKLgCo+QHhLIvchz+jRFP5GMzl8sja4xRHD/U="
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
 [typed-smiles."0.4.2"]
 url = "https://packages.typst.org/preview/typed-smiles-0.4.2.tar.gz"
 hash = "sha256-dIToSSo57dl1g4c4rUlid7RW9oCWDKcdSt5ZFVmuGNk="
@@ -44869,6 +47379,16 @@ license = [
 ]
 homepage = "https://github.com/TeddyHuang-00/typpuccino"
 
+[typshade."0.1.4"]
+url = "https://packages.typst.org/preview/typshade-0.1.4.tar.gz"
+hash = "sha256-agTbw1Rfpa7gZ/xGev+mIsLZ2g67tTDoe3sQHg6eVXc="
+typstDeps = []
+description = "Visualize multiple-sequence alignments for bioinformatics"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/rice8y/typshade"
+
 [typshade."0.1.3"]
 url = "https://packages.typst.org/preview/typshade-0.1.3.tar.gz"
 hash = "sha256-l/KH2BBu9ze2hd5291SGPhgYxnFuQw/Ax6/s0E05ZnM="
@@ -45230,6 +47750,26 @@ license = [
 ]
 homepage = "https://github.com/jrossi/typst-wasm-sqlite"
 
+[typsy."0.2.4"]
+url = "https://packages.typst.org/preview/typsy-0.2.4.tar.gz"
+hash = "sha256-FDaS0m0h6BpArRr3EM5WSz+Ixfkjru83k/deKxha8mg="
+typstDeps = []
+description = "Classes/structs, pattern matching, safe counters... and more! Your one-stop library for programming tools not already in core Typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/typsy"
+
+[typsy."0.2.3"]
+url = "https://packages.typst.org/preview/typsy-0.2.3.tar.gz"
+hash = "sha256-h2YcV3Y7J1GIVu3EVKmJGuLc31rzbBWC6bLUcGxcOtE="
+typstDeps = []
+description = "Classes/structs, pattern matching, safe counters... and more! Your one-stop library for programming tools not already in core Typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/typsy"
+
 [typsy."0.2.2"]
 url = "https://packages.typst.org/preview/typsy-0.2.2.tar.gz"
 hash = "sha256-tv+DWBqgSU6VfZPnO7GPg02bZLTG/QIr9cMxMLUUiL8="
@@ -46328,6 +48868,18 @@ license = [
 ]
 homepage = "https://github.com/rajeevvermaa/iitkgp-thesis"
 
+[unofficial-jascome-34j."1.0.4"]
+url = "https://packages.typst.org/preview/unofficial-jascome-34j-1.0.4.tar.gz"
+hash = "sha256-y60RZduNP63xMYosEE5gOB9l+yam4Cqf00Ydkhk+/AE="
+typstDeps = [
+    "jaconf_0_7_1",
+]
+description = "Unofficial template for JASCOME"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/34j/typst-unofficial-jascome-34j"
+
 [unofficial-kth-thesis-proposal."0.2.0"]
 url = "https://packages.typst.org/preview/unofficial-kth-thesis-proposal-0.2.0.tar.gz"
 hash = "sha256-vLgD9GuMEqlbXicFiXnognYOwEkOGq/iNJb+P35gSTk="
@@ -46481,6 +49033,16 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/ouc-bachelor-thesis"
 
+[unofficial-pku-mpl."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-pku-mpl-0.1.0.tar.gz"
+hash = "sha256-OyFYD+eg7JxAi8K43ju8H+7nNCtmeeCVwbcyxX4Ci74="
+typstDeps = []
+description = "Modern Physics Laboratory reports at PKU"
+license = [
+    "CC-BY-SA-4.0",
+]
+homepage = "https://github.com/xjsongphy/pkumpl-typst"
+
 [unofficial-sdu-lab-report."0.1.1"]
 url = "https://packages.typst.org/preview/unofficial-sdu-lab-report-0.1.1.tar.gz"
 hash = "sha256-LOrmkPtvnH7dX3cozigXxdMc4KRRaaJ4lpp+Ad5n6Hw="
@@ -46815,6 +49377,18 @@ license = [
 ]
 homepage = "https://github.com/pamitabh/uo-dissertation-2024"
 
+[unofficial-whu-lab-report."0.1.1"]
+url = "https://packages.typst.org/preview/unofficial-whu-lab-report-0.1.1.tar.gz"
+hash = "sha256-0YelQXjzJC7V1YV1hWNEQqIQ0tIN8uLHBBifkSBUAZU="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "An unofficial course lab report template for Wuhan University (WHU). 武汉大学计算机学院本科生课程设计报告模板(非官方"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zoomy14112/report-theme-whu"
+
 [unofficial-whu-lab-report."0.1.0"]
 url = "https://packages.typst.org/preview/unofficial-whu-lab-report-0.1.0.tar.gz"
 hash = "sha256-8Ofk7uKGckOH3ggjin/Y7xs8wdaceeHiQAfZJipY4pI="
@@ -47650,6 +50224,16 @@ license = [
 ]
 homepage = "https://github.com/switchlex/verseatile"
 
+[vhdl-parse."0.1.0"]
+url = "https://packages.typst.org/preview/vhdl-parse-0.1.0.tar.gz"
+hash = "sha256-xeqlMGPoWGFMKG4EfhNYRO9LHRPYL9+JhHjHI0oyv/4="
+typstDeps = []
+description = "Parse a VHDL file and extract data from it"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/daixiwen/typst-vhdl-parse"
+
 [vibrant-color."0.2.1"]
 url = "https://packages.typst.org/preview/vibrant-color-0.2.1.tar.gz"
 hash = "sha256-5UIXU8aEuFfi1tViqDS+kN0bmqUIQATT2TG6AEcN0Xk="
@@ -47786,6 +50370,17 @@ license = [
 ]
 homepage = "https://github.com/sasetz/fiit_template"
 
+[visillos-excelencia."0.2.0"]
+url = "https://packages.typst.org/preview/visillos-excelencia-0.2.0.tar.gz"
+hash = "sha256-LsdhT6OfAb7veWp6AB6HoZQhG3BDJ7PU+qmjNZ8cmNk="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Unofficial template for Excellence Baccalaureate projects at IES Carmen Martín Gaite (Spain) // Plantilla para los proyectos del Bachillerato de Excelencia del IES Carmen Martín Gaite"
+license = [
+    "MIT",
+]
+
 [visillos-excelencia."0.1.0"]
 url = "https://packages.typst.org/preview/visillos-excelencia-0.1.0.tar.gz"
 hash = "sha256-Ss3aNOfvXp1+ucT4ZefUi1RE8HyL9+h/ux0qfWMz8/E="
@@ -47831,6 +50426,26 @@ license = [
 ]
 homepage = "https://github.com/loicfontaine/vivid-cv"
 
+[vlna."0.3.0"]
+url = "https://packages.typst.org/preview/vlna-0.3.0.tar.gz"
+hash = "sha256-462QhTTCIgkDTHPVPc536Q4mbN0FL13ayWMjsE/tedc="
+typstDeps = []
+description = "Czech non-breaking spaces (vlna): short words, titles before/after a name and common abbreviations — with jump-to-source preserved"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/iamanro/typst-vlna"
+
+[vlna."0.2.0"]
+url = "https://packages.typst.org/preview/vlna-0.2.0.tar.gz"
+hash = "sha256-XnDhj2l3WBpvDMoVvORn6TxRdsvAnCrZyZyeb1PjX6w="
+typstDeps = []
+description = "Czech non-breaking spaces (vlna): short words, titles before/after a name and common abbreviations — with jump-to-source preserved"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/iamanro/typst-vlna"
+
 [vlna."0.1.1"]
 url = "https://packages.typst.org/preview/vlna-0.1.1.tar.gz"
 hash = "sha256-g26sPFG6Jb92aI657KAW1sbgaCZzKqUMiCqvha1CdcU="
@@ -48162,6 +50777,16 @@ license = [
 ]
 homepage = "https://github.com/ZaninDavide/wicked"
 
+[wired-ieee."1.0.0"]
+url = "https://packages.typst.org/preview/wired-ieee-1.0.0.tar.gz"
+hash = "sha256-teY5aErfmWd6qQBR4QXf/5ZJthBARQkHnhnXPOCYRFs="
+typstDeps = []
+description = "A multilanguage template for writing academic papers in the IEEE style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hugoocoto/wired-ieee"
+
 [wonderous-book."0.1.2"]
 url = "https://packages.typst.org/preview/wonderous-book-0.1.2.tar.gz"
 hash = "sha256-05BbnYMtnaHePyE72ZUr5GUWKdm8rnRdgD7PnDAwdUs="
@@ -48440,6 +51065,16 @@ license = [
 ]
 homepage = "https://github.com/xmdjy/exp-report-template"
 
+[xmlit."0.1.3"]
+url = "https://packages.typst.org/preview/xmlit-0.1.3.tar.gz"
+hash = "sha256-eZv4VV1DEyVC/2Bv9i5h5W/BGxVUjF8gvTA7+arm/t0="
+typstDeps = []
+description = "Generate XML documents using native syntax, serialize, and validate with RelaxNG schemas"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/siefkenj/typst-xmlit"
+
 [xodec."0.3.0"]
 url = "https://packages.typst.org/preview/xodec-0.3.0.tar.gz"
 hash = "sha256-7lNS6ID/kKdTZCBp9bSZml2Yn3IU9A+99g3ofe1Wx60="
@@ -48460,6 +51095,38 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/xodec"
 
+[xwysyy."0.4.0"]
+url = "https://packages.typst.org/preview/xwysyy-0.4.0.tar.gz"
+hash = "sha256-qsVr3/A2CbB6yq+AdrMPjR0+zljZuyL/iwB4IcQN1V4="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "physica_0_9_8",
+    "theorion_0_6_0",
+    "touying_0_7_4",
+]
+description = "Create academic slides and notes with touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xwysyy/xwysyy-typst"
+
+[xwysyy."0.3.0"]
+url = "https://packages.typst.org/preview/xwysyy-0.3.0.tar.gz"
+hash = "sha256-sEMHrNsHff++6RboEk7ehQU6DZqxxiMQz9+Q98yhuKw="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "physica_0_9_8",
+    "theorion_0_6_0",
+    "touying_0_7_4",
+]
+description = "Create academic slides and notes with touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xwysyy/xwysyy-typst"
+
 [xwysyy."0.1.0"]
 url = "https://packages.typst.org/preview/xwysyy-0.1.0.tar.gz"
 hash = "sha256-RrUyWRTTSzWIHYJEo5B64kDwjsQiI4Ce0Mp+KdqQUNg="
@@ -48630,6 +51297,31 @@ license = [
 ]
 homepage = "https://github.com/visika/yuan-resume"
 
+[yuuko-report."0.1.0"]
+url = "https://packages.typst.org/preview/yuuko-report-0.1.0.tar.gz"
+hash = "sha256-UVaV06VCg0ql1eDCjb/2gp1gU+oOjt/0FCSKmJY7flE="
+typstDeps = [
+    "kip_0_1_0",
+    "merman_0_1_0",
+]
+description = "Technical reports with portrait or landscape chart layouts"
+license = [
+    "MIT",
+    "MIT-0",
+]
+
+[zap."0.6.0"]
+url = "https://packages.typst.org/preview/zap-0.6.0.tar.gz"
+hash = "sha256-4yEtuSy9CYMyagM6J3ZBtIimZB+xWp0hYayBUkQk9hk="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A package to draw standards-inspired electronic circuits, powered by CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/grangelouis/zap"
+
 [zap."0.5.0"]
 url = "https://packages.typst.org/preview/zap-0.5.0.tar.gz"
 hash = "sha256-bbs5DMPey9+Pxqq1ezSiJ5iDFSCzZxe/GXdU2C6PFeM="
@@ -48968,6 +51660,16 @@ license = [
 ]
 homepage = "https://github.com/langonne/zen-utbm-report"
 
+[zen-zine."0.5.0"]
+url = "https://packages.typst.org/preview/zen-zine-0.5.0.tar.gz"
+hash = "sha256-yJnLwQ20J4ychbKGZoE7LfRlwlwTRwEPhWLXCbDF4qw="
+typstDeps = []
+description = "Excellently type-set a fun little zine"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/tomeichlersmith/zen-zine"
+
 [zen-zine."0.4.0"]
 url = "https://packages.typst.org/preview/zen-zine-0.4.0.tar.gz"
 hash = "sha256-3XnLH6U/OHDEwOzoiaVozefcVwMUJKG3Jlr68EwCcVs="
