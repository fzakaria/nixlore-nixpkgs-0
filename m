From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] ente-desktop: use electron 41
Date: Tue, 24 Mar 2026 20:45:05 +0000
Message-ID: <503151.patch.f4b89c10543e@nixpkgs.nixlore.dev>
In-Reply-To: <503151@nixpkgs.nixlore.dev>
References: <503151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503151/commits/f4b89c10543ef570643850a28efc324d21b011dd
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has updated to 41 without additional changes, but a new release has not yet been cut

(cherry picked from commit 6ff1ac9f7732b5c33c3a38a22d09ac21ee489edd)
---
 pkgs/by-name/en/ente-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index ad7939921bd1..a6b464b8f48f 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchYarnDeps,
   nodejs,
-  electron_38,
+  electron_41,
   yarnConfigHook,
   copyDesktopItems,
   vips,
@@ -21,7 +21,7 @@
   binaryen,
 }:
 let
-  electron = electron_38;
+  electron = electron_41;
 in
 
 stdenv.mkDerivation (finalAttrs: {
