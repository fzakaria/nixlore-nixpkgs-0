From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/67] mint-x-icons: drop dependency on ubuntu-themes
Date: Wed, 22 Jul 2026 15:58:01 +0000
Message-ID: <544598.patch.e2e5ee0c6193@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/e2e5ee0c6193a9caaaaf79000299435f3f79c3d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These require gtk-engine-murrine, which is going away.
---
 pkgs/by-name/mi/mint-x-icons/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-x-icons/package.nix b/pkgs/by-name/mi/mint-x-icons/package.nix
index 641a08730ac4..4a168aeb934b 100644
--- a/pkgs/by-name/mi/mint-x-icons/package.nix
+++ b/pkgs/by-name/mi/mint-x-icons/package.nix
@@ -6,7 +6,6 @@
   hicolor-icon-theme,
   gtk3,
   humanity-icon-theme,
-  ubuntu-themes,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -24,7 +23,6 @@ stdenvNoCC.mkDerivation rec {
     adwaita-icon-theme
     hicolor-icon-theme
     humanity-icon-theme
-    ubuntu-themes # provides ubuntu-mono-dark
   ];
 
   nativeBuildInputs = [
