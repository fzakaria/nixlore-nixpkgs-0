From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flatpak: 1.18.4 -> 1.18.6
Date: Mon, 30 Nov 2026 19:43:37 +0000
Message-ID: <595755.patch.945cb6df2a67@nixpkgs.nixlore.dev>
In-Reply-To: <595755@nixpkgs.nixlore.dev>
References: <595755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595755/commits/945cb6df2a67e54ad9fd7b7094b720babad9395f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c72a93aca4c580378a677d0bd53bd2d8cca5c440)
---
 pkgs/by-name/fl/flatpak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 2f9cedf01c55..87dc2226d9b3 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -80,7 +80,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak";
-  version = "1.18.4";
+  version = "1.18.6";
 
   # TODO: split out lib once we figure out what to do with triggerdir
   outputs = [
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
-    hash = "sha256-uJmnoAxI0sYmy47DP+VWcgs3bCWAXXIiQwwP3KTGrI0=";
+    hash = "sha256-qCKvrPw6Nhltv3+lZ/jTZhFHeVZBRpA/zu8IBbUUehQ=";
   };
 
   patches = [
