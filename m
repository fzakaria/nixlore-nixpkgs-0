From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.libXmu: 1.2.1 -> 1.3.0
Date: Mon, 26 Jan 2026 12:29:31 +0000
Message-ID: <483980.patch.e180ded27976@nixpkgs.nixlore.dev>
In-Reply-To: <483980@nixpkgs.nixlore.dev>
References: <483980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483980/commits/e180ded27976b6f4a43b1bd88e84ec8a34e0f7e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxmu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxmu/package.nix b/pkgs/by-name/li/libxmu/package.nix
index 301d03ff5678..85443e33af8f 100644
--- a/pkgs/by-name/li/libxmu/package.nix
+++ b/pkgs/by-name/li/libxmu/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxmu";
-  version = "1.2.1";
+  version = "1.3.0";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libXmu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/LJ3kySKOeX8xbnErsQMwHNLPKdqrD19HCZOf34U6LI=";
+    hash = "sha256-mDsJCiRaM/LqVhiVv4rtW3Ce8lrAavDhzP/s8VrMCdU=";
   };
 
   strictDeps = true;
