From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lasuite-docs: 4.2.0 -> 4.4.0
Date: Sat, 17 Jan 2026 17:08:00 +0000
Message-ID: <481092.patch.db35ea6a02b7@nixpkgs.nixlore.dev>
In-Reply-To: <481092@nixpkgs.nixlore.dev>
References: <481092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481092/commits/db35ea6a02b7124b8b4ee392c576327da9988d48
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/suitenumerique/docs/blob/v4.4.0/CHANGELOG.md
(cherry picked from commit 65298275faefe6e3ccf5a05d73a6c872cefbbc80)
---
 pkgs/by-name/la/lasuite-docs/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index adb7060169d8..3be6d11eec1d 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -17,12 +17,12 @@ let
     };
   };
 
-  version = "4.2.0";
+  version = "4.4.0";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-BQ2vJIEXS51dBkqdmKUuLB6hM8QRJW0zVDayYt8Pe+w=";
+    hash = "sha256-Cm/Ch7dBKInQYPFGfSlSMLgj8uQR6E3S+6gCFUyvFSU=";
   };
 
   mail-templates = stdenv.mkDerivation {
@@ -35,7 +35,7 @@ let
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/src/mail/yarn.lock";
-      hash = "sha256-kwt4vSIiC8NNaKmygl2moV8ft02eB4ylPND4oe9tBUA=";
+      hash = "sha256-g71OGg0PAo60h0bC+oOyvLvPOCg0pYXuYD8vsR5X9/k=";
     };
 
     nativeBuildInputs = [
@@ -91,6 +91,7 @@ python.pkgs.buildPythonApplication rec {
       factory-boy
       gunicorn
       jsonschema
+      langfuse
       lxml
       markdown
       mozilla-django-oidc
