From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: 2025.10.13.00 -> 2025.12.01.00
Date: Sat, 29 Nov 2025 21:47:03 +0000
Message-ID: <466393.patch.f4d535b9215d@nixpkgs.nixlore.dev>
In-Reply-To: <466393@nixpkgs.nixlore.dev>
References: <466393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466393/commits/f4d535b9215d9b75883a487eb1ea09a6388dcefa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 2e6584d32482..dbe8f9031a6b 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -41,7 +41,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "folly";
-  version = "2025.10.13.00";
+  version = "2025.12.01.00";
 
   # split outputs to reduce downstream closure sizes
   outputs = [
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "folly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k7PGxYF3HlNc5nPBV+MkELya/4yllkaMA37vcfES4NE=";
+    hash = "sha256-MVe6A/zWzeLP7llftJN+RWzvLu+jb24so+JXgm9dav0=";
   };
 
   nativeBuildInputs = [
