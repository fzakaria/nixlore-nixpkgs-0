From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrony: 4.8 -> 4.9
Date: Fri, 28 Aug 2026 12:50:16 +0000
Message-ID: <557371.patch.fc2103b5cf0f@nixpkgs.nixlore.dev>
In-Reply-To: <557371@nixpkgs.nixlore.dev>
References: <557371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557371/commits/fc2103b5cf0f618e56cb62f4bc9097ce1a288441
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrony/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index 892ae4217962..6eb1cd4c2bb1 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chrony";
-  version = "4.8";
+  version = "4.9";
 
   src = fetchurl {
     url = "https://chrony-project.org/releases/chrony-${finalAttrs.version}.tar.gz";
-    hash = "sha256-M+qOsqTa6qUG6Pyv1dbYkCftby8GCWRcbxSbVg0wFwY=";
+    hash = "sha256-SSTG9TAQW81bnp4zxIoq4b/YiSIshIC8QWAREO/IZNA=";
   };
 
   outputs = [
