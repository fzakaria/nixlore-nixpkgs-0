From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libabigail: 2.10 -> 3.0
Date: Thu, 08 Oct 2026 01:08:33 +0000
Message-ID: <571571.patch.5ddac5a6a441@nixpkgs.nixlore.dev>
In-Reply-To: <571571@nixpkgs.nixlore.dev>
References: <571571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571571/commits/5ddac5a6a44113ac26a67525babf0aaf2e9c2f48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libabigail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libabigail/package.nix b/pkgs/by-name/li/libabigail/package.nix
index 9a0ccc28af6e..f9fb64c8b8e9 100644
--- a/pkgs/by-name/li/libabigail/package.nix
+++ b/pkgs/by-name/li/libabigail/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libabigail";
-  version = "2.10";
+  version = "3.0";
 
   outputs = [
     "bin"
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://mirrors.kernel.org/sourceware/libabigail/libabigail-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DMEOZHE5gzDgAbn+N/HoxRCKmrYysIypY01sZLw4C3g=";
+    hash = "sha256-006nxLFQ9h4i7bHRYVfhLEP9GPjo8Jq84FPYLMr5LgY=";
   };
 
   nativeBuildInputs = [
