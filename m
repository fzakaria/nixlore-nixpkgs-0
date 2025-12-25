From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xwayland: update meta.homepage
Date: Thu, 25 Dec 2025 15:41:37 +0000
Message-ID: <474137.patch.31f7a8238574@nixpkgs.nixlore.dev>
In-Reply-To: <474137@nixpkgs.nixlore.dev>
References: <474137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474137/commits/31f7a82385745e82a5d8365abc8e1a053947bbda
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://wayland.freedesktop.org/xserver.html is 404.
---
 pkgs/by-name/xw/xwayland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index e9771299d6c0..f8016df2eb22 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "X server for interfacing X11 apps with the Wayland protocol";
-    homepage = "https://wayland.freedesktop.org/xserver.html";
+    homepage = "https://gitlab.freedesktop.org/xorg/xserver";
     license = lib.licenses.mit;
     mainProgram = "Xwayland";
     maintainers = with lib.maintainers; [
