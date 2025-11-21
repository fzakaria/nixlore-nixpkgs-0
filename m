From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cyrtranslit: 1.1.1 -> 1.2.0
Date: Fri, 21 Nov 2025 11:13:33 +0000
Message-ID: <463719.patch.c7ffc5e0b12d@nixpkgs.nixlore.dev>
In-Reply-To: <463719@nixpkgs.nixlore.dev>
References: <463719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463719/commits/c7ffc5e0b12d14e50a87970f9b4a5984b5d269ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyrtranslit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyrtranslit/default.nix b/pkgs/development/python-modules/cyrtranslit/default.nix
index 6631f1a19680..13cb468bf827 100644
--- a/pkgs/development/python-modules/cyrtranslit/default.nix
+++ b/pkgs/development/python-modules/cyrtranslit/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "cyrtranslit";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
   # Pypi tarball doesn't contain tests/
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "opendatakosovo";
     repo = "cyrillic-transliteration";
     tag = "v${version}";
-    hash = "sha256-t8UTOmjGqjmxU7+Po0/HmOPWAvcgZibaUC9dMlttA/0=";
+    hash = "sha256-hE5fru9Y5gU4zG2Kz76w5HbVXKBua/cJdhItz3ou0kY=";
   };
 
   build-system = [ setuptools ];
