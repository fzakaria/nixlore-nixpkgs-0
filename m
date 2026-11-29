From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-make: 2.9.3 -> 2.9.4
Date: Sun, 29 Nov 2026 00:57:54 +0000
Message-ID: <594819.patch.a5fc27d197bb@nixpkgs.nixlore.dev>
In-Reply-To: <594819@nixpkgs.nixlore.dev>
References: <594819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594819/commits/a5fc27d197bbcc8eae5b533d813705fa01c68dc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-make/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-make/package.nix b/pkgs/by-name/gn/gnustep-make/package.nix
index 089f4431217c..ef6df339e0ce 100644
--- a/pkgs/by-name/gn/gnustep-make/package.nix
+++ b/pkgs/by-name/gn/gnustep-make/package.nix
@@ -8,11 +8,11 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-make";
-  version = "2.9.3";
+  version = "2.9.4";
 
   src = fetchurl {
     url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-make-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-k8oyC3BieevKU3YNqJ1MPyu8VH9HI5ZxQKNDRtnwTCQ=";
+    sha256 = "sha256-uVa4nRwfeqxX2oogBYBYsRLtjPkpgH6p9xpHFjAQ5d0=";
   };
 
   configureFlags = [
