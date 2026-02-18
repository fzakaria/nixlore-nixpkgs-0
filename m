From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devede: 4.21.0 -> 4.21.1
Date: Wed, 18 Feb 2026 19:26:22 +0000
Message-ID: <491844.patch.b4cff50a7005@nixpkgs.nixlore.dev>
In-Reply-To: <491844@nixpkgs.nixlore.dev>
References: <491844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491844/commits/b4cff50a7005b100b5729542f79c82ae15a11eb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devede/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devede/package.nix b/pkgs/by-name/de/devede/package.nix
index 999c413e1d46..130b4e638b7a 100644
--- a/pkgs/by-name/de/devede/package.nix
+++ b/pkgs/by-name/de/devede/package.nix
@@ -26,7 +26,7 @@ let
 in
 buildPythonApplication (finalAttrs: {
   pname = "devede";
-  version = "4.21.0";
+  version = "4.21.1";
   format = "setuptools";
   namePrefix = "";
 
@@ -34,7 +34,7 @@ buildPythonApplication (finalAttrs: {
     owner = "rastersoft";
     repo = "devedeng";
     rev = finalAttrs.version;
-    hash = "sha256-sLJkIKw0ciX6spugbdO0eZ1dIkoHfuu5e/f2XwA70a0=";
+    hash = "sha256-ZOXoxK43yYzq3C4dIlW2xx/xjVIKr/v9k478TvrUbF8=";
   };
 
   nativeBuildInputs = [
