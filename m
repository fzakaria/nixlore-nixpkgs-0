From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: resolve pypi.org and related redirects
Date: Fri, 22 May 2026 23:10:24 +0000
Message-ID: <523187.patch.0438d3a58c2f@nixpkgs.nixlore.dev>
In-Reply-To: <523187@nixpkgs.nixlore.dev>
References: <523187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523187/commits/0438d3a58c2ff0294e34b662ecfe8e89b2db0eb9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rss2email/package.nix                          | 2 +-
 pkgs/development/misc/resholve/deps.nix                        | 2 +-
 pkgs/development/python-modules/atomicwrites/default.nix       | 2 +-
 pkgs/development/python-modules/avro-python3/default.nix       | 2 +-
 pkgs/development/python-modules/avro3k/default.nix             | 2 +-
 pkgs/development/python-modules/csscompressor/default.nix      | 2 +-
 pkgs/development/python-modules/filebrowser-safe/default.nix   | 2 +-
 pkgs/development/python-modules/grappelli-safe/default.nix     | 2 +-
 pkgs/development/python-modules/jsonrpclib-pelix/default.nix   | 2 +-
 pkgs/development/python-modules/manuel/default.nix             | 2 +-
 pkgs/development/python-modules/memory-profiler/default.nix    | 2 +-
 pkgs/development/python-modules/minimock/default.nix           | 2 +-
 pkgs/development/python-modules/numericalunits/default.nix     | 2 +-
 pkgs/development/python-modules/pdfkit/default.nix             | 2 +-
 pkgs/development/python-modules/progressbar/default.nix        | 2 +-
 pkgs/development/python-modules/progressbar33/default.nix      | 2 +-
 pkgs/development/python-modules/ptest/default.nix              | 2 +-
 pkgs/development/python-modules/pymysqlsa/default.nix          | 2 +-
 pkgs/development/python-modules/pync/default.nix               | 2 +-
 pkgs/development/python-modules/pytest-catchlog/default.nix    | 2 +-
 pkgs/development/python-modules/pytest-flakes/default.nix      | 2 +-
 pkgs/development/python-modules/pytest-postgresql/default.nix  | 2 +-
 pkgs/development/python-modules/pytest-quickcheck/default.nix  | 2 +-
 pkgs/development/python-modules/pytestcache/default.nix        | 2 +-
 pkgs/development/python-modules/python-jenkins/default.nix     | 2 +-
 pkgs/development/python-modules/random2/default.nix            | 2 +-
 pkgs/development/python-modules/requestsexceptions/default.nix | 2 +-
 pkgs/development/python-modules/rfc3987/default.nix            | 2 +-
 pkgs/development/python-modules/roman/default.nix              | 2 +-
 pkgs/development/python-modules/sh/default.nix                 | 2 +-
 pkgs/development/python-modules/termstyle/default.nix          | 2 +-
 pkgs/development/python-modules/testrepository/default.nix     | 2 +-
 pkgs/development/python-modules/tlslite/default.nix            | 2 +-
 pkgs/development/python-modules/toposort/default.nix           | 2 +-
 pkgs/development/python-modules/traceback2/default.nix         | 2 +-
 pkgs/development/python-modules/traits/default.nix             | 2 +-
 pkgs/development/python-modules/zope-exceptions/default.nix    | 2 +-
 pkgs/development/python2-modules/setuptools/default.nix        | 2 +-
 38 files changed, 38 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/rs/rss2email/package.nix b/pkgs/by-name/rs/rss2email/package.nix
index 3eceba79351c..19677fff4678 100644
--- a/pkgs/by-name/rs/rss2email/package.nix
+++ b/pkgs/by-name/rs/rss2email/package.nix
@@ -73,7 +73,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Tool that converts RSS/Atom newsfeeds to email";
-    homepage = "https://pypi.python.org/pypi/rss2email";
+    homepage = "https://pypi.org/project/rss2email/";
     license = lib.licenses.gpl2;
     mainProgram = "r2e";
   };
diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
index 9b161bd4c7c4..e96e049528c1 100644
--- a/pkgs/development/misc/resholve/deps.nix
+++ b/pkgs/development/misc/resholve/deps.nix
@@ -54,7 +54,7 @@ rec {
 
     meta = {
       description = "Python 2 and 3 compatibility library";
-      homepage = "https://pypi.python.org/pypi/six/";
+      homepage = "https://pypi.org/project/six/";
       license = lib.licenses.mit;
     };
   };
diff --git a/pkgs/development/python-modules/atomicwrites/default.nix b/pkgs/development/python-modules/atomicwrites/default.nix
index 7ff5c7719bd1..e916a433d26d 100644
--- a/pkgs/development/python-modules/atomicwrites/default.nix
+++ b/pkgs/development/python-modules/atomicwrites/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Atomic file writes on POSIX";
-    homepage = "https://pypi.python.org/pypi/atomicwrites";
+    homepage = "https://pypi.org/project/atomicwrites/";
     maintainers = with lib.maintainers; [ matthiasbeyer ];
     license = lib.licenses.mit;
   };
diff --git a/pkgs/development/python-modules/avro-python3/default.nix b/pkgs/development/python-modules/avro-python3/default.nix
index 0555833e7772..76e66516ce24 100644
--- a/pkgs/development/python-modules/avro-python3/default.nix
+++ b/pkgs/development/python-modules/avro-python3/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   meta = {
     description = "Serialization and RPC framework";
     mainProgram = "avro";
-    homepage = "https://pypi.python.org/pypi/avro-python3/";
+    homepage = "https://pypi.org/project/avro-python3/";
     license = lib.licenses.asl20;
 
     maintainers = [
diff --git a/pkgs/development/python-modules/avro3k/default.nix b/pkgs/development/python-modules/avro3k/default.nix
index 94c4d665a032..adfbe1b3b232 100644
--- a/pkgs/development/python-modules/avro3k/default.nix
+++ b/pkgs/development/python-modules/avro3k/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = {
     description = "Serialization and RPC framework";
     mainProgram = "avro";
-    homepage = "https://pypi.python.org/pypi/avro3k/";
+    homepage = "https://pypi.org/project/avro3k/";
     license = lib.licenses.asl20;
   };
 }
diff --git a/pkgs/development/python-modules/csscompressor/default.nix b/pkgs/development/python-modules/csscompressor/default.nix
index 63ef02e24001..e6a1e5245633 100644
--- a/pkgs/development/python-modules/csscompressor/default.nix
+++ b/pkgs/development/python-modules/csscompressor/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python port of YUI CSS Compressor";
-    homepage = "https://pypi.python.org/pypi/csscompressor";
+    homepage = "https://pypi.org/project/csscompressor/";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/filebrowser-safe/default.nix b/pkgs/development/python-modules/filebrowser-safe/default.nix
index 76b571db02e3..4d5b173d95fc 100644
--- a/pkgs/development/python-modules/filebrowser-safe/default.nix
+++ b/pkgs/development/python-modules/filebrowser-safe/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
       dependency for the Mezzanine CMS for Django.
     '';
     homepage = "https://github.com/stephenmcd/filebrowser-safe";
-    downloadPage = "https://pypi.python.org/pypi/filebrowser_safe/";
+    downloadPage = "https://pypi.org/project/filebrowser_safe/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ prikhi ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/python-modules/grappelli-safe/default.nix b/pkgs/development/python-modules/grappelli-safe/default.nix
index a3bdd01fbac2..867cfc69f0bf 100644
--- a/pkgs/development/python-modules/grappelli-safe/default.nix
+++ b/pkgs/development/python-modules/grappelli-safe/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
       address these specific issues.
     '';
     homepage = "https://github.com/stephenmcd/grappelli-safe";
-    downloadPage = "http://pypi.python.org/pypi/grappelli_safe/";
+    downloadPage = "http://pypi.org/pypi/grappelli_safe/";
     changelog = "https://github.com/stephenmcd/grappelli-safe/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ prikhi ];
diff --git a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
index 2cb170527d3a..dd899a95a12b 100644
--- a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
+++ b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "JSON RPC client library - Pelix compatible fork";
-    homepage = "https://pypi.python.org/pypi/jsonrpclib-pelix/";
+    homepage = "https://pypi.org/project/jsonrpclib-pelix/";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/manuel/default.nix b/pkgs/development/python-modules/manuel/default.nix
index af03bd46263e..6fcb892bd977 100644
--- a/pkgs/development/python-modules/manuel/default.nix
+++ b/pkgs/development/python-modules/manuel/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Documentation builder";
-    homepage = "https://pypi.python.org/pypi/manuel";
+    homepage = "https://pypi.org/project/manuel/";
     license = lib.licenses.zpl20;
   };
 }
diff --git a/pkgs/development/python-modules/memory-profiler/default.nix b/pkgs/development/python-modules/memory-profiler/default.nix
index 4bc43fcc11c1..49a6b2fe9b0f 100644
--- a/pkgs/development/python-modules/memory-profiler/default.nix
+++ b/pkgs/development/python-modules/memory-profiler/default.nix
@@ -27,7 +27,7 @@ python.pkgs.buildPythonPackage rec {
       This is a python module for monitoring memory consumption of a process as
       well as line-by-line analysis of memory consumption for python programs.
     '';
-    homepage = "https://pypi.python.org/pypi/memory_profiler";
+    homepage = "https://pypi.org/project/memory_profiler/";
     license = lib.licenses.bsd3;
   };
 }
diff --git a/pkgs/development/python-modules/minimock/default.nix b/pkgs/development/python-modules/minimock/default.nix
index 4a18a6b8051e..fa45081db6a1 100644
--- a/pkgs/development/python-modules/minimock/default.nix
+++ b/pkgs/development/python-modules/minimock/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Minimalistic mocking library";
-    homepage = "https://pypi.python.org/pypi/MiniMock";
+    homepage = "https://pypi.org/project/MiniMock/";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/numericalunits/default.nix b/pkgs/development/python-modules/numericalunits/default.nix
index b58fcf9cba67..b848048f1549 100644
--- a/pkgs/development/python-modules/numericalunits/default.nix
+++ b/pkgs/development/python-modules/numericalunits/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    homepage = "http://pypi.python.org/pypi/numericalunits";
+    homepage = "http://pypi.org/pypi/numericalunits/";
     description = "Package that lets you define quantities with unit";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nickcao ];
diff --git a/pkgs/development/python-modules/pdfkit/default.nix b/pkgs/development/python-modules/pdfkit/default.nix
index f46b6263d183..13c20f2d8fd9 100644
--- a/pkgs/development/python-modules/pdfkit/default.nix
+++ b/pkgs/development/python-modules/pdfkit/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    homepage = "https://pypi.python.org/pypi/pdfkit";
+    homepage = "https://pypi.org/project/pdfkit/";
     description = "Wkhtmltopdf python wrapper to convert html to pdf using the webkit rendering engine and qt";
     license = lib.licenses.mit;
   };
diff --git a/pkgs/development/python-modules/progressbar/default.nix b/pkgs/development/python-modules/progressbar/default.nix
index e2065eb4aab7..8b0abbfb3cf3 100644
--- a/pkgs/development/python-modules/progressbar/default.nix
+++ b/pkgs/development/python-modules/progressbar/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   doCheck = false;
 
   meta = {
-    homepage = "https://pypi.python.org/pypi/progressbar";
+    homepage = "https://pypi.org/project/progressbar/";
     description = "Text progressbar library for python";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/progressbar33/default.nix b/pkgs/development/python-modules/progressbar33/default.nix
index 41e9665ba20e..2c12014436bf 100644
--- a/pkgs/development/python-modules/progressbar33/default.nix
+++ b/pkgs/development/python-modules/progressbar33/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    homepage = "https://pypi.python.org/pypi/progressbar33";
+    homepage = "https://pypi.org/project/progressbar33/";
     description = "Text progressbar library for python";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ twey ];
diff --git a/pkgs/development/python-modules/ptest/default.nix b/pkgs/development/python-modules/ptest/default.nix
index def86273b9dc..ff673696b05d 100644
--- a/pkgs/development/python-modules/ptest/default.nix
+++ b/pkgs/development/python-modules/ptest/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Test classes and test cases using decorators, execute test cases by command line, and get clear reports";
-    homepage = "https://pypi.python.org/pypi/ptest";
+    homepage = "https://pypi.org/project/ptest/";
     license = lib.licenses.asl20;
     mainProgram = "ptest";
   };
diff --git a/pkgs/development/python-modules/pymysqlsa/default.nix b/pkgs/development/python-modules/pymysqlsa/default.nix
index 2ae6dd05fdcf..e2d8503e0621 100644
--- a/pkgs/development/python-modules/pymysqlsa/default.nix
+++ b/pkgs/development/python-modules/pymysqlsa/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "PyMySQL dialect for SQL Alchemy";
-    homepage = "https://pypi.python.org/pypi/pymysql_sa";
+    homepage = "https://pypi.org/project/pymysql_sa/";
     license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/development/python-modules/pync/default.nix b/pkgs/development/python-modules/pync/default.nix
index 77d23b4cb627..53979649277d 100644
--- a/pkgs/development/python-modules/pync/default.nix
+++ b/pkgs/development/python-modules/pync/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python Wrapper for Mac OS 10.8 Notification Center";
-    homepage = "https://pypi.python.org/pypi/pync";
+    homepage = "https://pypi.org/project/pync/";
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/pytest-catchlog/default.nix b/pkgs/development/python-modules/pytest-catchlog/default.nix
index 032a7b6f12ed..903cbfec0fab 100644
--- a/pkgs/development/python-modules/pytest-catchlog/default.nix
+++ b/pkgs/development/python-modules/pytest-catchlog/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     license = lib.licenses.mit;
-    homepage = "https://pypi.python.org/pypi/pytest-catchlog/";
+    homepage = "https://pypi.org/project/pytest-catchlog/";
     description = "py.test plugin to catch log messages. This is a fork of pytest-capturelog";
   };
 }
diff --git a/pkgs/development/python-modules/pytest-flakes/default.nix b/pkgs/development/python-modules/pytest-flakes/default.nix
index 49bc9fd62ef2..8f2260ec8f52 100644
--- a/pkgs/development/python-modules/pytest-flakes/default.nix
+++ b/pkgs/development/python-modules/pytest-flakes/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     license = lib.licenses.mit;
-    homepage = "https://pypi.python.org/pypi/pytest-flakes";
+    homepage = "https://pypi.org/project/pytest-flakes/";
     description = "Pytest plugin to check source code with pyflakes";
   };
 })
diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
index ad9fe9193407..da045d8d4eaa 100644
--- a/pkgs/development/python-modules/pytest-postgresql/default.nix
+++ b/pkgs/development/python-modules/pytest-postgresql/default.nix
@@ -70,7 +70,7 @@ buildPythonPackage rec {
   doCheck = !stdenv.buildPlatform.isDarwin;
 
   meta = {
-    homepage = "https://pypi.python.org/pypi/pytest-postgresql";
+    homepage = "https://pypi.org/project/pytest-postgresql/";
     description = "Pytest plugin that enables you to test code on a temporary PostgreSQL database";
     changelog = "https://github.com/dbfixtures/pytest-postgresql/blob/v${version}/CHANGES.rst";
     license = lib.licenses.lgpl3Plus;
diff --git a/pkgs/development/python-modules/pytest-quickcheck/default.nix b/pkgs/development/python-modules/pytest-quickcheck/default.nix
index 8d42e33fd8f9..44c514d36a4e 100644
--- a/pkgs/development/python-modules/pytest-quickcheck/default.nix
+++ b/pkgs/development/python-modules/pytest-quickcheck/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     license = lib.licenses.asl20;
-    homepage = "https://pypi.python.org/pypi/pytest-quickcheck";
+    homepage = "https://pypi.org/project/pytest-quickcheck/";
     description = "Pytest plugin to generate random data inspired by QuickCheck";
     maintainers = with lib.maintainers; [ onny ];
   };
diff --git a/pkgs/development/python-modules/pytestcache/default.nix b/pkgs/development/python-modules/pytestcache/default.nix
index 165d6da5ad0b..9b6be02d845f 100644
--- a/pkgs/development/python-modules/pytestcache/default.nix
+++ b/pkgs/development/python-modules/pytestcache/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   meta = {
     license = lib.licenses.mit;
-    homepage = "https://pypi.python.org/pypi/pytest-cache/";
+    homepage = "https://pypi.org/project/pytest-cache/";
     description = "Pytest plugin with mechanisms for caching across test runs";
   };
 }
diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
index a5e622ff3647..85ee49cea231 100644
--- a/pkgs/development/python-modules/python-jenkins/default.nix
+++ b/pkgs/development/python-modules/python-jenkins/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python bindings for the remote Jenkins API";
-    homepage = "https://pypi.python.org/pypi/python-jenkins";
+    homepage = "https://pypi.org/project/python-jenkins/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ gador ];
   };
diff --git a/pkgs/development/python-modules/random2/default.nix b/pkgs/development/python-modules/random2/default.nix
index 46664c793c2e..9e23cfcd8b3d 100644
--- a/pkgs/development/python-modules/random2/default.nix
+++ b/pkgs/development/python-modules/random2/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    homepage = "http://pypi.python.org/pypi/random2";
+    homepage = "http://pypi.org/pypi/random2/";
     description = "Python 3 compatible Python 2 `random` Module";
     license = lib.licenses.psfl;
   };
diff --git a/pkgs/development/python-modules/requestsexceptions/default.nix b/pkgs/development/python-modules/requestsexceptions/default.nix
index 4a1fbfb6a06f..e9d7957ced51 100644
--- a/pkgs/development/python-modules/requestsexceptions/default.nix
+++ b/pkgs/development/python-modules/requestsexceptions/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Import exceptions from potentially bundled packages in requests";
-    homepage = "https://pypi.python.org/pypi/requestsexceptions";
+    homepage = "https://pypi.org/project/requestsexceptions/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ makefu ];
     platforms = lib.platforms.all;
diff --git a/pkgs/development/python-modules/rfc3987/default.nix b/pkgs/development/python-modules/rfc3987/default.nix
index fe50586b3bcc..10d144063a21 100644
--- a/pkgs/development/python-modules/rfc3987/default.nix
+++ b/pkgs/development/python-modules/rfc3987/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   doCheck = false;
   meta = {
-    homepage = "https://pypi.python.org/pypi/rfc3987";
+    homepage = "https://pypi.org/project/rfc3987/";
     license = lib.licenses.gpl3Plus;
     description = "Parsing and validation of URIs (RFC 3986) and IRIs (RFC 3987)";
     maintainers = with lib.maintainers; [ vanschelven ];
diff --git a/pkgs/development/python-modules/roman/default.nix b/pkgs/development/python-modules/roman/default.nix
index ccda094ade4c..754a889cc795 100644
--- a/pkgs/development/python-modules/roman/default.nix
+++ b/pkgs/development/python-modules/roman/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Integer to Roman numerals converter";
     changelog = "https://github.com/zopefoundation/roman/blob/${finalAttrs.version}/CHANGES.rst";
-    homepage = "https://pypi.python.org/pypi/roman";
+    homepage = "https://pypi.org/project/roman/";
     license = lib.licenses.psfl;
     maintainers = with lib.maintainers; [ sigmanificient ];
     mainProgram = "roman";
diff --git a/pkgs/development/python-modules/sh/default.nix b/pkgs/development/python-modules/sh/default.nix
index 562f0375bead..b21bbfa82957 100644
--- a/pkgs/development/python-modules/sh/default.nix
+++ b/pkgs/development/python-modules/sh/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python subprocess interface";
-    homepage = "https://pypi.python.org/pypi/sh/";
+    homepage = "https://pypi.org/project/sh/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ siriobalmelli ];
   };
diff --git a/pkgs/development/python-modules/termstyle/default.nix b/pkgs/development/python-modules/termstyle/default.nix
index f982ad0a4adb..b5314ac8f5dd 100644
--- a/pkgs/development/python-modules/termstyle/default.nix
+++ b/pkgs/development/python-modules/termstyle/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Console colouring for python";
-    homepage = "https://pypi.python.org/pypi/python-termstyle/0.1.10";
+    homepage = "https://pypi.org/project/python-termstyle/";
     license = lib.licenses.bsdOriginal;
   };
 }
diff --git a/pkgs/development/python-modules/testrepository/default.nix b/pkgs/development/python-modules/testrepository/default.nix
index d30375552f04..edaaeed18d9d 100644
--- a/pkgs/development/python-modules/testrepository/default.nix
+++ b/pkgs/development/python-modules/testrepository/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   meta = {
     description = "Database of test results which can be used as part of developer workflow";
     mainProgram = "testr";
-    homepage = "https://pypi.python.org/pypi/testrepository";
+    homepage = "https://pypi.org/project/testrepository/";
     license = lib.licenses.bsd2;
   };
 }
diff --git a/pkgs/development/python-modules/tlslite/default.nix b/pkgs/development/python-modules/tlslite/default.nix
index 59ed24bda1a6..88e170587cc5 100644
--- a/pkgs/development/python-modules/tlslite/default.nix
+++ b/pkgs/development/python-modules/tlslite/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Pure Python implementation of SSL and TLS";
-    homepage = "https://pypi.python.org/pypi/tlslite";
+    homepage = "https://pypi.org/project/tlslite/";
     license = lib.licenses.bsd3;
   };
 }
diff --git a/pkgs/development/python-modules/toposort/default.nix b/pkgs/development/python-modules/toposort/default.nix
index 78b203ea659a..5e7cbd9f4dd0 100644
--- a/pkgs/development/python-modules/toposort/default.nix
+++ b/pkgs/development/python-modules/toposort/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Topological sort algorithm";
-    homepage = "https://pypi.python.org/pypi/toposort/";
+    homepage = "https://pypi.org/project/toposort/";
     maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
diff --git a/pkgs/development/python-modules/traceback2/default.nix b/pkgs/development/python-modules/traceback2/default.nix
index b3749f3035d4..008f7280b39e 100644
--- a/pkgs/development/python-modules/traceback2/default.nix
+++ b/pkgs/development/python-modules/traceback2/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Backport of traceback to older supported Pythons";
-    homepage = "https://pypi.python.org/pypi/traceback2/";
+    homepage = "https://pypi.org/project/traceback2/";
     license = lib.licenses.psfl;
   };
 }
diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
index 7576758fec8e..2de1b37160a2 100644
--- a/pkgs/development/python-modules/traits/default.nix
+++ b/pkgs/development/python-modules/traits/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Explicitly typed attributes for Python";
-    homepage = "https://pypi.python.org/pypi/traits";
+    homepage = "https://pypi.org/project/traits/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
   };
diff --git a/pkgs/development/python-modules/zope-exceptions/default.nix b/pkgs/development/python-modules/zope-exceptions/default.nix
index 96f7aaf9ae26..a01897360938 100644
--- a/pkgs/development/python-modules/zope-exceptions/default.nix
+++ b/pkgs/development/python-modules/zope-exceptions/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Exception interfaces and implementations";
-    homepage = "https://pypi.python.org/pypi/zope.exceptions";
+    homepage = "https://pypi.org/project/zope.exceptions/";
     changelog = "https://github.com/zopefoundation/zope.exceptions/blob/${version}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = with lib.maintainers; [ nickcao ];
diff --git a/pkgs/development/python2-modules/setuptools/default.nix b/pkgs/development/python2-modules/setuptools/default.nix
index 38aaf07f863e..ec9ef6cd29d3 100644
--- a/pkgs/development/python2-modules/setuptools/default.nix
+++ b/pkgs/development/python2-modules/setuptools/default.nix
@@ -77,7 +77,7 @@ buildPythonPackage {
 
   meta = {
     description = "Utilities to facilitate the installation of Python packages";
-    homepage = "https://pypi.python.org/pypi/setuptools";
+    homepage = "https://pypi.org/project/setuptools/";
     license = with lib.licenses; [
       psfl
       zpl20
