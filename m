From: "Oliver" <barutorc@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniwm: update upstream url and homepage
Date: Sat, 19 Sep 2026 02:11:58 +0000
Message-ID: <564764.patch.7614b510b334@nixpkgs.nixlore.dev>
In-Reply-To: <564764@nixpkgs.nixlore.dev>
References: <564764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564764/commits/7614b510b334565a868b1b9d0ea74b2042ab2af9
X-GitHub-Login: BarutSRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OmniWM moved from github.com/BarutSRB/OmniWM to the OmniNull
organization. The old URLs redirect, but point the source URL and
homepage at the canonical location. The release asset and its hash
are unchanged, so this does not rebuild the package.
---
 pkgs/by-name/om/omniwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
index db7693651580..3a77c1e3af04 100644
--- a/pkgs/by-name/om/omniwm/package.nix
+++ b/pkgs/by-name/om/omniwm/package.nix
@@ -10,7 +10,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "0.6.8";
 
   src = fetchurl {
-    url = "https://github.com/BarutSRB/OmniWM/releases/download/v${finalAttrs.version}/OmniWM-v${finalAttrs.version}.zip";
+    url = "https://github.com/OmniNull/OmniWM/releases/download/v${finalAttrs.version}/OmniWM-v${finalAttrs.version}.zip";
     hash = "sha256-CCOWPIpcO96FT3/dA82MJcRCGkC9b3SETyyPfBaiZ2U=";
   };
 
@@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "MacOS Niri and Hyprland inspired tiling window manager";
-    homepage = "https://github.com/BarutSRB/OmniWM";
+    homepage = "https://github.com/OmniNull/OmniWM";
     license = lib.licenses.gpl2Only;
     mainProgram = "OmniWM";
     platforms = [ "aarch64-darwin" ];
