From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libspectrum: 1.8.0 -> 1.9.0
Date: Wed, 09 Dec 2026 13:56:10 +0000
Message-ID: <599840.patch.9beb21350b75@nixpkgs.nixlore.dev>
In-Reply-To: <599840@nixpkgs.nixlore.dev>
References: <599840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599840/commits/9beb21350b75ffad21ee2e8d81ccc9b65f0123e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspectrum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libspectrum/package.nix b/pkgs/by-name/li/libspectrum/package.nix
index 8f75fc04e5e7..9dbe874426df 100644
--- a/pkgs/by-name/li/libspectrum/package.nix
+++ b/pkgs/by-name/li/libspectrum/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libspectrum";
-  version = "1.8.0";
+  version = "1.9.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "mirror://sourceforge/fuse-emulator/libspectrum-${finalAttrs.version}.tar.gz";
-    hash = "sha256-OjMi+QbwVJhxY8LpcHFgt82jAu5G1kERx8tuwzrcnQQ=";
+    hash = "sha256-g8KhneAh06aUU+GhoXgs9auDMHJNdFnBTapYgAWiMEk=";
   };
 
   nativeBuildInputs = [
