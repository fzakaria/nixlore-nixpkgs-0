From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] various: consistent formatting for toPythonApplication
Date: Tue, 12 May 2026 05:03:50 +0000
Message-ID: <519258.patch.f14ae0326e4e@nixpkgs.nixlore.dev>
In-Reply-To: <519258@nixpkgs.nixlore.dev>
References: <519258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519258/commits/f14ae0326e4ef257f4165bd6e1265253a75ef037
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ag/aggregate6/package.nix                 |  5 +----
 pkgs/by-name/be/beets-minimal/package.nix              |  6 +-----
 pkgs/by-name/be/beets/package.nix                      |  6 +-----
 pkgs/by-name/ca/cairosvg/package.nix                   |  4 +---
 pkgs/by-name/ca/cardimpose/package.nix                 |  2 +-
 pkgs/by-name/co/controku/package.nix                   |  5 +----
 pkgs/by-name/co/copier/package.nix                     |  5 +----
 pkgs/by-name/cr/crewai/package.nix                     |  6 +-----
 pkgs/by-name/cr/crypt4gh/package.nix                   |  4 +---
 pkgs/by-name/cr/cryptolyzer/package.nix                |  4 +---
 pkgs/by-name/cs/csaf-tool/package.nix                  |  6 +-----
 pkgs/by-name/cy/cynthion/package.nix                   |  6 +-----
 pkgs/by-name/dn/dnsight/package.nix                    |  4 ++--
 pkgs/by-name/do/docling/package.nix                    |  4 +---
 pkgs/by-name/dt/dt-schema/package.nix                  |  6 +-----
 pkgs/by-name/ey/eyed3/package.nix                      |  4 +---
 pkgs/by-name/fa/fastapi-cli/package.nix                |  5 +----
 pkgs/by-name/fa/fava-investor/package.nix              |  2 +-
 pkgs/by-name/fa/fava/package.nix                       |  2 +-
 pkgs/by-name/fi/files-to-prompt/package.nix            |  4 +---
 pkgs/by-name/gh/ghmap/package.nix                      |  2 +-
 pkgs/by-name/gi/gitingest/package.nix                  |  4 +---
 pkgs/by-name/gr/granian/package.nix                    |  5 +----
 pkgs/by-name/ic/icdiff/package.nix                     |  4 +---
 pkgs/by-name/ke/keymap-drawer/package.nix              |  5 +----
 pkgs/by-name/ku/kubernetes-validate/package.nix        |  5 +----
 pkgs/by-name/la/langgraph-cli/package.nix              |  4 +---
 pkgs/by-name/la/lastversion/package.nix                |  5 +----
 pkgs/by-name/ma/mallard-ducktype/package.nix           |  5 +----
 pkgs/by-name/ma/manim-slides/package.nix               |  7 +++----
 pkgs/by-name/ma/manim/package.nix                      |  5 +----
 pkgs/by-name/ma/mat2/package.nix                       |  7 +------
 pkgs/by-name/ni/nipap/package.nix                      |  6 +-----
 pkgs/by-name/no/nodeenv/package.nix                    |  5 +----
 pkgs/by-name/no/nose2pytest/package.nix                |  4 +---
 pkgs/by-name/od/oddsprout/package.nix                  |  6 +-----
 pkgs/by-name/on/online-judge-verify-helper/package.nix |  5 +----
 pkgs/by-name/ph/phart/package.nix                      |  4 +---
 pkgs/by-name/pl/plover_4/package.nix                   |  4 +---
 pkgs/by-name/pl/plover_5/package.nix                   |  4 +---
 pkgs/by-name/pr/prefect/package.nix                    |  2 +-
 pkgs/by-name/pr/pricehist/package.nix                  |  2 +-
 pkgs/by-name/py/pyglossary-gui/package.nix             | 10 ++++------
 pkgs/by-name/py/pynitrokey/package.nix                 |  5 +----
 pkgs/by-name/re/rembg/package.nix                      |  4 +---
 pkgs/by-name/sa/sarif-tools/package.nix                |  5 +----
 pkgs/by-name/sb/sbom2dot/package.nix                   |  6 +-----
 pkgs/by-name/sb/sbom4files/package.nix                 |  6 +-----
 pkgs/by-name/sl/slob/package.nix                       |  6 +-----
 pkgs/by-name/sn/snappy-topology/package.nix            |  2 +-
 pkgs/by-name/un/unicodeit/package.nix                  |  6 +-----
 pkgs/by-name/zp/zpp/package.nix                        |  4 +---
 52 files changed, 58 insertions(+), 186 deletions(-)

diff --git a/pkgs/by-name/ag/aggregate6/package.nix b/pkgs/by-name/ag/aggregate6/package.nix
index c9a5c83e78bf..fa6e60a66f45 100644
--- a/pkgs/by-name/ag/aggregate6/package.nix
+++ b/pkgs/by-name/ag/aggregate6/package.nix
@@ -1,4 +1 @@
-{ python3Packages }:
-
-with python3Packages;
-toPythonApplication aggregate6
+{ python3Packages }: with python3Packages; toPythonApplication aggregate6
diff --git a/pkgs/by-name/be/beets-minimal/package.nix b/pkgs/by-name/be/beets-minimal/package.nix
index de0125445743..bce0cc0b16f5 100644
--- a/pkgs/by-name/be/beets-minimal/package.nix
+++ b/pkgs/by-name/be/beets-minimal/package.nix
@@ -1,5 +1 @@
-{
-  python3,
-}:
-
-python3.pkgs.toPythonApplication python3.pkgs.beets-minimal
+{ python3Packages }: with python3Packages; toPythonApplication beets-minimal
diff --git a/pkgs/by-name/be/beets/package.nix b/pkgs/by-name/be/beets/package.nix
index 0d8837e0c0d8..7bec7cf1b4d3 100644
--- a/pkgs/by-name/be/beets/package.nix
+++ b/pkgs/by-name/be/beets/package.nix
@@ -1,5 +1 @@
-{
-  python3,
-}:
-
-python3.pkgs.toPythonApplication python3.pkgs.beets
+{ python3Packages }: with python3Packages; toPythonApplication beets
diff --git a/pkgs/by-name/ca/cairosvg/package.nix b/pkgs/by-name/ca/cairosvg/package.nix
index c000927312c4..552b9e0dae55 100644
--- a/pkgs/by-name/ca/cairosvg/package.nix
+++ b/pkgs/by-name/ca/cairosvg/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.cairosvg
+{ python3Packages }: with python3Packages; toPythonApplication cairosvg
diff --git a/pkgs/by-name/ca/cardimpose/package.nix b/pkgs/by-name/ca/cardimpose/package.nix
index d5507ebe81da..bb0e2fe12646 100644
--- a/pkgs/by-name/ca/cardimpose/package.nix
+++ b/pkgs/by-name/ca/cardimpose/package.nix
@@ -1 +1 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.cardimpose
+{ python3Packages }: with python3Packages; toPythonApplication cardimpose
diff --git a/pkgs/by-name/co/controku/package.nix b/pkgs/by-name/co/controku/package.nix
index 029b4a37c61b..6207858e4811 100644
--- a/pkgs/by-name/co/controku/package.nix
+++ b/pkgs/by-name/co/controku/package.nix
@@ -1,6 +1,3 @@
-{
-  python3Packages,
-}:
-
+{ python3Packages }:
 with python3Packages;
 toPythonApplication (controku.override { buildApplication = true; })
diff --git a/pkgs/by-name/co/copier/package.nix b/pkgs/by-name/co/copier/package.nix
index 2c63d67dcb76..7b1b5a7cb620 100644
--- a/pkgs/by-name/co/copier/package.nix
+++ b/pkgs/by-name/co/copier/package.nix
@@ -1,4 +1 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.copier
+{ python3Packages }: with python3Packages; toPythonApplication copier
diff --git a/pkgs/by-name/cr/crewai/package.nix b/pkgs/by-name/cr/crewai/package.nix
index bfb1422d1782..904b05d61289 100644
--- a/pkgs/by-name/cr/crewai/package.nix
+++ b/pkgs/by-name/cr/crewai/package.nix
@@ -1,5 +1 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.crewai
+{ python3Packages }: with python3Packages; toPythonApplication crewai
diff --git a/pkgs/by-name/cr/crypt4gh/package.nix b/pkgs/by-name/cr/crypt4gh/package.nix
index 49b5c19f76e9..7925803da07c 100644
--- a/pkgs/by-name/cr/crypt4gh/package.nix
+++ b/pkgs/by-name/cr/crypt4gh/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.crypt4gh
+{ python3Packages }: with python3Packages; toPythonApplication crypt4gh
diff --git a/pkgs/by-name/cr/cryptolyzer/package.nix b/pkgs/by-name/cr/cryptolyzer/package.nix
index 3fb3be4e0a7f..b7051b32e54e 100644
--- a/pkgs/by-name/cr/cryptolyzer/package.nix
+++ b/pkgs/by-name/cr/cryptolyzer/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.cryptolyzer
+{ python3Packages }: with python3Packages; toPythonApplication cryptolyzer
diff --git a/pkgs/by-name/cs/csaf-tool/package.nix b/pkgs/by-name/cs/csaf-tool/package.nix
index 7bf230eb5a7a..4ec860bcd4ee 100644
--- a/pkgs/by-name/cs/csaf-tool/package.nix
+++ b/pkgs/by-name/cs/csaf-tool/package.nix
@@ -1,5 +1 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.csaf-tool
+{ python3Packages }: with python3Packages; toPythonApplication csaf-tool
diff --git a/pkgs/by-name/cy/cynthion/package.nix b/pkgs/by-name/cy/cynthion/package.nix
index 59c1005d8628..ac381ab61faa 100644
--- a/pkgs/by-name/cy/cynthion/package.nix
+++ b/pkgs/by-name/cy/cynthion/package.nix
@@ -1,5 +1 @@
-{
-  python3,
-}:
-
-python3.pkgs.toPythonApplication python3.pkgs.cynthion
+{ python3Packages }: with python3Packages; toPythonApplication cynthion
diff --git a/pkgs/by-name/dn/dnsight/package.nix b/pkgs/by-name/dn/dnsight/package.nix
index 73f35e491ff1..37a366b4a4b8 100644
--- a/pkgs/by-name/dn/dnsight/package.nix
+++ b/pkgs/by-name/dn/dnsight/package.nix
@@ -1,5 +1,5 @@
 { python3Packages }:
-
-(python3Packages.toPythonApplication python3Packages.dnsight).overrideAttrs {
+with python3Packages;
+(toPythonApplication dnsight).overrideAttrs {
   __structuredAttrs = true;
 }
diff --git a/pkgs/by-name/do/docling/package.nix b/pkgs/by-name/do/docling/package.nix
index 5c655207eb95..5bb6878092a4 100644
--- a/pkgs/by-name/do/docling/package.nix
+++ b/pkgs/by-name/do/docling/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.docling
+{ python3Packages }: with python3Packages; toPythonApplication docling
diff --git a/pkgs/by-name/dt/dt-schema/package.nix b/pkgs/by-name/dt/dt-schema/package.nix
index 3cffc72ca6fe..d2cc95de6319 100644
--- a/pkgs/by-name/dt/dt-schema/package.nix
+++ b/pkgs/by-name/dt/dt-schema/package.nix
@@ -1,5 +1 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.dtschema
+{ python3Packages }: with python3Packages; toPythonApplication dtschema
diff --git a/pkgs/by-name/ey/eyed3/package.nix b/pkgs/by-name/ey/eyed3/package.nix
index 1dfb0c7b503f..21f526d8a4b3 100644
--- a/pkgs/by-name/ey/eyed3/package.nix
+++ b/pkgs/by-name/ey/eyed3/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.eyed3
+{ python3Packages }: with python3Packages; toPythonApplication eyed3
diff --git a/pkgs/by-name/fa/fastapi-cli/package.nix b/pkgs/by-name/fa/fastapi-cli/package.nix
index 0c274ad6f138..f47eec5d3fed 100644
--- a/pkgs/by-name/fa/fastapi-cli/package.nix
+++ b/pkgs/by-name/fa/fastapi-cli/package.nix
@@ -1,4 +1 @@
-{ python3 }:
-
-with python3.pkgs;
-toPythonApplication fastapi-cli
+{ python3Packages }: with python3Packages; toPythonApplication fastapi-cli
diff --git a/pkgs/by-name/fa/fava-investor/package.nix b/pkgs/by-name/fa/fava-investor/package.nix
index 10f1ea23fd7c..d3a9bf1c069c 100644
--- a/pkgs/by-name/fa/fava-investor/package.nix
+++ b/pkgs/by-name/fa/fava-investor/package.nix
@@ -1 +1 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.fava-investor
+{ python3Packages }: with python3Packages; toPythonApplication fava-investor
diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
index a7bc173cc7f5..191b5e292430 100644
--- a/pkgs/by-name/fa/fava/package.nix
+++ b/pkgs/by-name/fa/fava/package.nix
@@ -1 +1 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.fava
+{ python3Packages }: with python3Packages; toPythonApplication fava
diff --git a/pkgs/by-name/fi/files-to-prompt/package.nix b/pkgs/by-name/fi/files-to-prompt/package.nix
index bba3859edb6b..a9c532cd8121 100644
--- a/pkgs/by-name/fi/files-to-prompt/package.nix
+++ b/pkgs/by-name/fi/files-to-prompt/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.files-to-prompt
+{ python3Packages }: with python3Packages; toPythonApplication files-to-prompt
diff --git a/pkgs/by-name/gh/ghmap/package.nix b/pkgs/by-name/gh/ghmap/package.nix
index 4b60a24e41c3..b4d441cc6c10 100644
--- a/pkgs/by-name/gh/ghmap/package.nix
+++ b/pkgs/by-name/gh/ghmap/package.nix
@@ -1 +1 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.ghmap
+{ python3Packages }: with python3Packages; toPythonApplication ghmap
diff --git a/pkgs/by-name/gi/gitingest/package.nix b/pkgs/by-name/gi/gitingest/package.nix
index 5730bfd6d303..ad07f5776be8 100644
--- a/pkgs/by-name/gi/gitingest/package.nix
+++ b/pkgs/by-name/gi/gitingest/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.gitingest
+{ python3Packages }: with python3Packages; toPythonApplication gitingest
diff --git a/pkgs/by-name/gr/granian/package.nix b/pkgs/by-name/gr/granian/package.nix
index b7ae540a4696..faf7f59eefc4 100644
--- a/pkgs/by-name/gr/granian/package.nix
+++ b/pkgs/by-name/gr/granian/package.nix
@@ -1,4 +1 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.granian
+{ python3Packages }: with python3Packages; toPythonApplication granian
diff --git a/pkgs/by-name/ic/icdiff/package.nix b/pkgs/by-name/ic/icdiff/package.nix
index 98144d145cd0..b5f3fd770e2c 100644
--- a/pkgs/by-name/ic/icdiff/package.nix
+++ b/pkgs/by-name/ic/icdiff/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.icdiff
+{ python3Packages }: with python3Packages; toPythonApplication icdiff
diff --git a/pkgs/by-name/ke/keymap-drawer/package.nix b/pkgs/by-name/ke/keymap-drawer/package.nix
index 2b77b42af1f5..474208c46965 100644
--- a/pkgs/by-name/ke/keymap-drawer/package.nix
+++ b/pkgs/by-name/ke/keymap-drawer/package.nix
@@ -1,4 +1 @@
-{
-  python3,
-}:
-python3.pkgs.toPythonApplication python3.pkgs.keymap-drawer
+{ python3Packages }: with python3Packages; toPythonApplication keymap-drawer
diff --git a/pkgs/by-name/ku/kubernetes-validate/package.nix b/pkgs/by-name/ku/kubernetes-validate/package.nix
index 39a609259a14..c44ac9ae20e6 100644
--- a/pkgs/by-name/ku/kubernetes-validate/package.nix
+++ b/pkgs/by-name/ku/kubernetes-validate/package.nix
@@ -1,4 +1 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.kubernetes-validate
+{ python3Packages }: with python3Packages; toPythonApplication kubernetes-validate
diff --git a/pkgs/by-name/la/langgraph-cli/package.nix b/pkgs/by-name/la/langgraph-cli/package.nix
index c307b728b76d..cee7c0e816a6 100644
--- a/pkgs/by-name/la/langgraph-cli/package.nix
+++ b/pkgs/by-name/la/langgraph-cli/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.langgraph-cli
+{ python3Packages }: with python3Packages; toPythonApplication langgraph-cli
diff --git a/pkgs/by-name/la/lastversion/package.nix b/pkgs/by-name/la/lastversion/package.nix
index a9d3aef43c5d..38c874665c0c 100644
--- a/pkgs/by-name/la/lastversion/package.nix
+++ b/pkgs/by-name/la/lastversion/package.nix
@@ -1,4 +1 @@
-{ python3Packages }:
-
-with python3Packages;
-toPythonApplication lastversion
+{ python3Packages }: with python3Packages; toPythonApplication lastversion
diff --git a/pkgs/by-name/ma/mallard-ducktype/package.nix b/pkgs/by-name/ma/mallard-ducktype/package.nix
index 7a9f1f890e8f..60ebf7b8b0fc 100644
--- a/pkgs/by-name/ma/mallard-ducktype/package.nix
+++ b/pkgs/by-name/ma/mallard-ducktype/package.nix
@@ -1,4 +1 @@
-{ python3 }:
-
-with python3.pkgs;
-toPythonApplication mallard-ducktype
+{ python3Packages }: with python3Packages; toPythonApplication mallard-ducktype
diff --git a/pkgs/by-name/ma/manim-slides/package.nix b/pkgs/by-name/ma/manim-slides/package.nix
index 5b37008c726a..bedecc00076b 100644
--- a/pkgs/by-name/ma/manim-slides/package.nix
+++ b/pkgs/by-name/ma/manim-slides/package.nix
@@ -1,6 +1,5 @@
-{
-  python3Packages,
-}:
-(python3Packages.toPythonApplication python3Packages.manim-slides).overridePythonAttrs (oldAttrs: {
+{ python3Packages }:
+with python3Packages;
+(toPythonApplication manim-slides).overridePythonAttrs (oldAttrs: {
   dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.pyqt6-full;
 })
diff --git a/pkgs/by-name/ma/manim/package.nix b/pkgs/by-name/ma/manim/package.nix
index 1e42bcb75ff5..99169bc4e40f 100644
--- a/pkgs/by-name/ma/manim/package.nix
+++ b/pkgs/by-name/ma/manim/package.nix
@@ -1,4 +1 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.manim
+{ python3Packages }: with python3Packages; toPythonApplication manim
diff --git a/pkgs/by-name/ma/mat2/package.nix b/pkgs/by-name/ma/mat2/package.nix
index 25c21c612c4f..ec496f2a5c36 100644
--- a/pkgs/by-name/ma/mat2/package.nix
+++ b/pkgs/by-name/ma/mat2/package.nix
@@ -1,6 +1 @@
-{
-  python3Packages,
-}:
-
-with python3Packages;
-toPythonApplication mat2
+{ python3Packages }: with python3Packages; toPythonApplication mat2
diff --git a/pkgs/by-name/ni/nipap/package.nix b/pkgs/by-name/ni/nipap/package.nix
index ba60b802d831..be1c6bfa23c5 100644
--- a/pkgs/by-name/ni/nipap/package.nix
+++ b/pkgs/by-name/ni/nipap/package.nix
@@ -1,5 +1 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.nipap
+{ python3Packages }: with python3Packages; toPythonApplication nipap
diff --git a/pkgs/by-name/no/nodeenv/package.nix b/pkgs/by-name/no/nodeenv/package.nix
index ddf3cd59ef3e..2f8b337530b1 100644
--- a/pkgs/by-name/no/nodeenv/package.nix
+++ b/pkgs/by-name/no/nodeenv/package.nix
@@ -1,4 +1 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.nodeenv
+{ python3Packages }: with python3Packages; toPythonApplication nodeenv
diff --git a/pkgs/by-name/no/nose2pytest/package.nix b/pkgs/by-name/no/nose2pytest/package.nix
index 74d426181c22..881704f3ec4a 100644
--- a/pkgs/by-name/no/nose2pytest/package.nix
+++ b/pkgs/by-name/no/nose2pytest/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.nose2pytest
+{ python3Packages }: with python3Packages; toPythonApplication nose2pytest
diff --git a/pkgs/by-name/od/oddsprout/package.nix b/pkgs/by-name/od/oddsprout/package.nix
index d02f1bf46af7..1bd086bb0ad2 100644
--- a/pkgs/by-name/od/oddsprout/package.nix
+++ b/pkgs/by-name/od/oddsprout/package.nix
@@ -1,5 +1 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.oddsprout
+{ python3Packages }: with python3Packages; toPythonApplication oddsprout
diff --git a/pkgs/by-name/on/online-judge-verify-helper/package.nix b/pkgs/by-name/on/online-judge-verify-helper/package.nix
index f3a0b05d370d..bcf4d6054ada 100644
--- a/pkgs/by-name/on/online-judge-verify-helper/package.nix
+++ b/pkgs/by-name/on/online-judge-verify-helper/package.nix
@@ -1,4 +1 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.online-judge-verify-helper
+{ python3Packages }: with python3Packages; toPythonApplication online-judge-verify-helper
diff --git a/pkgs/by-name/ph/phart/package.nix b/pkgs/by-name/ph/phart/package.nix
index a2ff7cd98cef..d7490ab976a2 100644
--- a/pkgs/by-name/ph/phart/package.nix
+++ b/pkgs/by-name/ph/phart/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.phart
+{ python3Packages }: with python3Packages; toPythonApplication phart
diff --git a/pkgs/by-name/pl/plover_4/package.nix b/pkgs/by-name/pl/plover_4/package.nix
index eed2b2361775..71c410a3628a 100644
--- a/pkgs/by-name/pl/plover_4/package.nix
+++ b/pkgs/by-name/pl/plover_4/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.plover_4
+{ python3Packages }: with python3Packages; toPythonApplication plover_4
diff --git a/pkgs/by-name/pl/plover_5/package.nix b/pkgs/by-name/pl/plover_5/package.nix
index 20ecfa171780..207153bf5183 100644
--- a/pkgs/by-name/pl/plover_5/package.nix
+++ b/pkgs/by-name/pl/plover_5/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.plover_5
+{ python3Packages }: with python3Packages; toPythonApplication plover_5
diff --git a/pkgs/by-name/pr/prefect/package.nix b/pkgs/by-name/pr/prefect/package.nix
index 3665acfe6825..fa21b5ed18c7 100644
--- a/pkgs/by-name/pr/prefect/package.nix
+++ b/pkgs/by-name/pr/prefect/package.nix
@@ -1 +1 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.prefect
+{ python3Packages }: with python3Packages; toPythonApplication prefect
diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
index 72295b65be8a..235fff781a42 100644
--- a/pkgs/by-name/pr/pricehist/package.nix
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -1 +1 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.pricehist
+{ python3Packages }: with python3Packages; toPythonApplication pricehist
diff --git a/pkgs/by-name/py/pyglossary-gui/package.nix b/pkgs/by-name/py/pyglossary-gui/package.nix
index 71b74f9cb113..c269be5c9918 100644
--- a/pkgs/by-name/py/pyglossary-gui/package.nix
+++ b/pkgs/by-name/py/pyglossary-gui/package.nix
@@ -1,9 +1,7 @@
-{
-  python3,
-}:
-
-python3.pkgs.toPythonApplication (
-  python3.pkgs.pyglossary.override {
+{ python3Packages }:
+with python3Packages;
+toPythonApplication (
+  pyglossary.override {
     enableGui = true;
     enableCmd = true;
   }
diff --git a/pkgs/by-name/py/pynitrokey/package.nix b/pkgs/by-name/py/pynitrokey/package.nix
index c0fb4438251f..7360a90195c4 100644
--- a/pkgs/by-name/py/pynitrokey/package.nix
+++ b/pkgs/by-name/py/pynitrokey/package.nix
@@ -1,4 +1 @@
-{ python3 }:
-
-with python3.pkgs;
-toPythonApplication pynitrokey
+{ python3Packages }: with python3Packages; toPythonApplication pynitrokey
diff --git a/pkgs/by-name/re/rembg/package.nix b/pkgs/by-name/re/rembg/package.nix
index c6cab6631a65..a0f748a0acbe 100644
--- a/pkgs/by-name/re/rembg/package.nix
+++ b/pkgs/by-name/re/rembg/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication (python3Packages.rembg.override { withCli = true; })
+{ python3Packages }: with python3Packages; toPythonApplication (rembg.override { withCli = true; })
diff --git a/pkgs/by-name/sa/sarif-tools/package.nix b/pkgs/by-name/sa/sarif-tools/package.nix
index 881c2604eef9..26dbbfcb44e2 100644
--- a/pkgs/by-name/sa/sarif-tools/package.nix
+++ b/pkgs/by-name/sa/sarif-tools/package.nix
@@ -1,4 +1 @@
-{ python3Packages }:
-
-with python3Packages;
-toPythonApplication sarif-tools
+{ python3Packages }: with python3Packages; toPythonApplication sarif-tools
diff --git a/pkgs/by-name/sb/sbom2dot/package.nix b/pkgs/by-name/sb/sbom2dot/package.nix
index 0b3d64c3dafc..6a6dbdacf910 100644
--- a/pkgs/by-name/sb/sbom2dot/package.nix
+++ b/pkgs/by-name/sb/sbom2dot/package.nix
@@ -1,5 +1 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.sbom2dot
+{ python3Packages }: with python3Packages; toPythonApplication sbom2dot
diff --git a/pkgs/by-name/sb/sbom4files/package.nix b/pkgs/by-name/sb/sbom4files/package.nix
index 46a151b7f97a..596a31584c23 100644
--- a/pkgs/by-name/sb/sbom4files/package.nix
+++ b/pkgs/by-name/sb/sbom4files/package.nix
@@ -1,5 +1 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.sbom4files
+{ python3Packages }: with python3Packages; toPythonApplication sbom4files
diff --git a/pkgs/by-name/sl/slob/package.nix b/pkgs/by-name/sl/slob/package.nix
index 338e7bff9b1e..3e2ea2288b32 100644
--- a/pkgs/by-name/sl/slob/package.nix
+++ b/pkgs/by-name/sl/slob/package.nix
@@ -1,5 +1 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.slob
+{ python3Packages }: with python3Packages; toPythonApplication slob
diff --git a/pkgs/by-name/sn/snappy-topology/package.nix b/pkgs/by-name/sn/snappy-topology/package.nix
index 7b86cbc394f1..4b02047c1a40 100644
--- a/pkgs/by-name/sn/snappy-topology/package.nix
+++ b/pkgs/by-name/sn/snappy-topology/package.nix
@@ -1 +1 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.snappy
+{ python3Packages }: with python3Packages; toPythonApplication snappy
diff --git a/pkgs/by-name/un/unicodeit/package.nix b/pkgs/by-name/un/unicodeit/package.nix
index c9abda9386aa..ee6d62ddc7d4 100644
--- a/pkgs/by-name/un/unicodeit/package.nix
+++ b/pkgs/by-name/un/unicodeit/package.nix
@@ -1,5 +1 @@
-{
-  python3Packages,
-}:
-with python3Packages;
-toPythonApplication unicodeit
+{ python3Packages }: with python3Packages; toPythonApplication unicodeit
diff --git a/pkgs/by-name/zp/zpp/package.nix b/pkgs/by-name/zp/zpp/package.nix
index abf58bc12fca..d140e409cb8c 100644
--- a/pkgs/by-name/zp/zpp/package.nix
+++ b/pkgs/by-name/zp/zpp/package.nix
@@ -1,3 +1 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.zpp
+{ python3Packages }: with python3Packages; toPythonApplication zpp
