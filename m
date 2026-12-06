From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripwire: 0.7.0 -> 0.7.1
Date: Sun, 06 Dec 2026 21:28:00 +0000
Message-ID: <598469.patch.7f8422715d9e@nixpkgs.nixlore.dev>
In-Reply-To: <598469@nixpkgs.nixlore.dev>
References: <598469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598469/commits/7f8422715d9ebd95b7aeff08405d1d6377997902
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripwire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripwire/package.nix b/pkgs/by-name/ri/ripwire/package.nix
index b1f35a1bad48..70648e87169c 100644
--- a/pkgs/by-name/ri/ripwire/package.nix
+++ b/pkgs/by-name/ri/ripwire/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripwire";
-  version = "0.7.0";
+  version = "0.7.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "redhat-et";
     repo = "ripwire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rY2LW3/n0IwRe+biRW1JFbMPk7qseVF8VGxFBDLyBTA=";
+    hash = "sha256-8I/+NSM3+l1ANTxVckGrEzJPbEoDBUgvJDIq0MYWH2U=";
   };
 
   # Unvendor tree-sitter
