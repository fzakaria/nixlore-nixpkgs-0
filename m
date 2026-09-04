From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysdl3: 0.9.11b1 -> 0.9.12b1
Date: Fri, 04 Sep 2026 21:12:21 +0000
Message-ID: <560011.patch.8d65ffa07998@nixpkgs.nixlore.dev>
In-Reply-To: <560011@nixpkgs.nixlore.dev>
References: <560011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560011/commits/8d65ffa07998da4b48f9cfe1d22d7f0fdfde2223
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysdl3/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
index 9819fb6d9bde..ac09e2410a46 100644
--- a/pkgs/development/python-modules/pysdl3/default.nix
+++ b/pkgs/development/python-modules/pysdl3/default.nix
@@ -19,18 +19,18 @@
 let
   dochash =
     if stdenv.hostPlatform.isLinux then
-      "sha256-7Uc1kfbfizpRmAr5h3rpTX565wvbZfbbbYcJh9s96DY="
+      "sha256-mTuEUOWfGR0BGg+NCRi2ybtXPcYH+NaPi7Ov1yXihBY="
     else if stdenv.hostPlatform.isDarwin then
-      "sha256-gumVIn/st/mgdPpQA/BLZD0sI5qLf1EJRQ90rKLXjvQ="
+      "sha256-U/N2wrRL0DSWlfz5b1mmbbVUGzQx1+oax+mHaswufFc="
     else if stdenv.hostPlatform.isWindows then
-      "sha256-55Ti6HUzlptSf9ozaz0kmYMz+6EAcOcnZ0R64rZYISY="
+      "sha256-laj/aX4AAmLnIDlp/hiftOH3vJo41anfIGZm0pBHpgM="
     else
       throw "PySDL3 does not support ${stdenv.hostPlatform.uname.system}";
   lib_ext = stdenv.hostPlatform.extensions.sharedLibrary;
 in
 buildPythonPackage rec {
   pname = "pysdl3";
-  version = "0.9.11b1";
+  version = "0.9.12b1";
   pyproject = true;
 
   pythonImportsCheck = [ "sdl3" ];
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     owner = "Aermoss";
     repo = "PySDL3";
     tag = "v${version}";
-    hash = "sha256-fATBYZ4DYpOYYr09SwfODaWqEwQtig0smqI2Pjnv9uo=";
+    hash = "sha256-CI/WQ6JxcyUVYZh0AJQMkdh1YGXZAO/xf3sZcjbqkIY=";
   };
 
   docfile = fetchurl {
