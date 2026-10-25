From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ulauncher: 5.15.7 -> 5.16.2
Date: Sun, 25 Oct 2026 16:00:30 +0000
Message-ID: <578867.patch.419c6738007d@nixpkgs.nixlore.dev>
In-Reply-To: <578867@nixpkgs.nixlore.dev>
References: <578867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578867/commits/419c6738007d45ae4306df54dac1177ba5d71965
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulauncher/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ul/ulauncher/package.nix b/pkgs/by-name/ul/ulauncher/package.nix
index cdd35d440c44..a720960263b1 100644
--- a/pkgs/by-name/ul/ulauncher/package.nix
+++ b/pkgs/by-name/ul/ulauncher/package.nix
@@ -25,12 +25,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ulauncher";
-  version = "5.15.7";
+  version = "5.16.2";
   pyproject = true;
 
   src = fetchurl {
     url = "https://github.com/Ulauncher/Ulauncher/releases/download/${finalAttrs.version}/ulauncher_${finalAttrs.version}.tar.gz";
-    hash = "sha256-YgOw3Gyy/o8qorWAnAlQrAZ2ZTnyP3PagLs2Qkdg788=";
+    hash = "sha256-WiKfURgMdW/aaNKtt2ThZT/vH0tfBa+gGzFjcl9q2qw=";
   };
 
   nativeBuildInputs = [
@@ -81,11 +81,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   patches = [
     ./fix-path.patch
     ./fix-extensions.patch
-    (fetchpatch {
-      name = "support-gir1.2-webkit2-4.1.patch";
-      url = "https://src.fedoraproject.org/rpms/ulauncher/raw/rawhide/f/support-gir1.2-webkit2-4.1.patch";
-      hash = "sha256-w1c+Yf6SA3fyMrMn1LXzCXf5yuynRYpofkkUqZUKLS8=";
-    })
   ];
 
   postPatch = ''
