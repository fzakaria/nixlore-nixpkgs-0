From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-desktop: bump to electron_37
Date: Sat, 13 Sep 2025 12:12:50 +0000
Message-ID: <442605.patch.586de32ddc24@nixpkgs.nixlore.dev>
In-Reply-To: <442605@nixpkgs.nixlore.dev>
References: <442605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442605/commits/586de32ddc246630afb27dc9855ddc4430e1dbf8
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches the upstream, we just forgot to update it

https://github.com/ente-io/ente/blob/photosd-v1.7.14/desktop/package.json#L51
---
 pkgs/by-name/en/ente-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 3d0eef9ea368..06e57581f319 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchYarnDeps,
   nodejs,
-  electron_35,
+  electron_37,
   yarnConfigHook,
   copyDesktopItems,
   vips,
@@ -15,7 +15,7 @@
   imagemagick,
 }:
 let
-  electron = electron_35;
+  electron = electron_37;
 in
 
 stdenv.mkDerivation (finalAttrs: {
