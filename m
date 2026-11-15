From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/appimage: add libgpg-error
Date: Sun, 15 Nov 2026 16:41:56 +0000
Message-ID: <588660.patch.852ba35863e6@nixpkgs.nixlore.dev>
In-Reply-To: <588660@nixpkgs.nixlore.dev>
References: <588660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588660/commits/852ba35863e63ba20f65b39039d08523713312a1
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This library is in the excludelist but missing here.
---
 pkgs/build-support/appimage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index f62ee9a08f30..16a29690da48 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -155,6 +155,7 @@ rec {
         bzip2
         zlib
         gdk-pixbuf
+        libgpg-error
 
         libxinerama
         libxdamage
