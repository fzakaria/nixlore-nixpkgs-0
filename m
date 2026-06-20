From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblo: 0.35 -> 0.36
Date: Sat, 20 Jun 2026 02:07:09 +0000
Message-ID: <533478.patch.526b1e87da96@nixpkgs.nixlore.dev>
In-Reply-To: <533478@nixpkgs.nixlore.dev>
References: <533478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533478/commits/526b1e87da96a1a3f76614a434190ba3d64b8341
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
index 341c1036f914..16a4dd71d3e9 100644
--- a/pkgs/by-name/li/liblo/package.nix
+++ b/pkgs/by-name/li/liblo/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblo";
-  version = "0.35";
+  version = "0.36";
 
   src = fetchurl {
     url = "mirror://sourceforge/liblo/liblo/${finalAttrs.version}/liblo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-msxPflok8zRy6azX5Am3vWgQpG8KHzz+7Ooi1g86rhM=";
+    hash = "sha256-wI0Ugy6Nz48GhAQFgkpPlhGgyz2u0BmJRjJsdAlByLY=";
   };
 
   nativeBuildInputs = [
