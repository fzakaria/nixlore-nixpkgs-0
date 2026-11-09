From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.radixtarget: 4.3.0 -> 4.3.1
Date: Mon, 09 Nov 2026 10:56:27 +0000
Message-ID: <585384.patch.b369388916f8@nixpkgs.nixlore.dev>
In-Reply-To: <585384@nixpkgs.nixlore.dev>
References: <585384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585384/commits/b369388916f8f0514b90e6ad8e3dde424f0a8a30
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radixtarget/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/radixtarget/default.nix b/pkgs/development/python-modules/radixtarget/default.nix
index 19b7889272be..656055269941 100644
--- a/pkgs/development/python-modules/radixtarget/default.nix
+++ b/pkgs/development/python-modules/radixtarget/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "radixtarget";
-  version = "4.3.0";
+  version = "4.3.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-uHmznv6XpjmeejmG8lnZKMDxfl9hZES3quFYn89BO3E=";
+    hash = "sha256-lgGB+cVwLbIBhk1GSsC3ksZtN7kootlLPlSsNnrSEgs=";
   };
 
   postUnpack = ''
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-FIkZm4bgkBNOT4n3X9uKfdkYQZiuxPXBl/rpcX/wH/o=";
+    hash = "sha256-yJ50Eg40kq78v+b3B/1XEhbmlDvieGU/zlmhgK6ooRc=";
   };
 
   build-system = [
