From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkuPackages: fixes
Date: Sat, 08 Aug 2026 10:16:06 +0000
Message-ID: <550449.patch.076666e41add@nixpkgs.nixlore.dev>
In-Reply-To: <550449@nixpkgs.nixlore.dev>
References: <550449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550449/commits/076666e41add7e025f5dbed449392d1f6964a1dd
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/akku/overrides.nix      | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
index 2cdc55e53c86..64c2d5d473a9 100644
--- a/pkgs/tools/package-management/akku/overrides.nix
+++ b/pkgs/tools/package-management/akku/overrides.nix
@@ -104,6 +104,13 @@ in
   ufo-threaded-function = skipTests;
   ufo-timer = skipTests;
   ufo-try = skipTests;
+  srfi-19 = skipTests;
+  dataframe = skipTests;
+  surfage = skipTests;
+  fectors = skipTests;
+  gnuplot-pipe = skipTests;
+  wak-ssax = skipTests;
+  chez-stats = skipTests;
 
   # unsupported schemes, it seems.
   loko-srfi = broken;
@@ -121,7 +128,6 @@ in
   chibi-math-linalg = broken;
   chibi-mecab = broken;
   chibi-ssl = broken;
-  chibi-voting = broken;
   chibi-xgboost = broken;
   dockerfile = broken;
   in-progress-hash-bimaps = broken;
@@ -138,7 +144,6 @@ in
   rapid-syntax = broken;
   read-char-if = broken;
   shell-quote = broken;
-  srfi-19 = broken;
   srfi-64 = broken;
   srfi-179 = broken;
   string-inflection = broken;
@@ -148,30 +153,21 @@ in
   agave = broken;
   box2d-lite = broken;
   chez-soop = broken;
-  chez-stats = broken;
-  dataframe = broken;
-  dharmalab = broken;
   dorodango = broken;
-  fectors = broken;
   fs-fatfs = broken;
   fs-partitions = broken;
-  gnuplot-pipe = broken;
   http-pixiu = broken;
   influx-client = broken;
   linenoise = broken;
-  mpl = broken;
   mummel = broken;
-  ocelotl = broken;
   r6lint = broken;
   r6rs-clos = broken;
   r6rs-coap = broken;
   r6rs-msgpack = broken;
   scheme-bytestructures = broken;
-  surfage = broken;
   swish = broken;
   text-mode = broken;
   thunderchez = broken;
-  wak-ssax = broken;
   wak-sxml-tools = broken;
   yxskaft = broken;
 }
