From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.libXrandr: 1.5.4 -> 1.5.5
Date: Mon, 26 Jan 2026 12:42:20 +0000
Message-ID: <483992.patch.013f733c1edd@nixpkgs.nixlore.dev>
In-Reply-To: <483992@nixpkgs.nixlore.dev>
References: <483992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483992/commits/013f733c1edd083c2f914ddf6c83af7ff421176b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxrandr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxrandr/package.nix b/pkgs/by-name/li/libxrandr/package.nix
index 93a575ce705b..c4d67efbcf8e 100644
--- a/pkgs/by-name/li/libxrandr/package.nix
+++ b/pkgs/by-name/li/libxrandr/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxrandr";
-  version = "1.5.4";
+  version = "1.5.5";
 
   outputs = [
     "out"
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libXrandr-${finalAttrs.version}.tar.xz";
-    hash = "sha256-GtWwZTdfSoWRWqYGEcxkB8BgSSohTX+dryFL51LDtNM=";
+    hash = "sha256-crkiwudlQ06enwlgFIBwvUUEsogmPihopMzOG3zydno=";
   };
 
   strictDeps = true;
