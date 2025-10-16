From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gruvbox-gtk-theme: drop gnome-themes-extra dependency
Date: Thu, 16 Oct 2025 11:30:07 +0000
Message-ID: <452559.patch.493b07c59a15@nixpkgs.nixlore.dev>
In-Reply-To: <452559@nixpkgs.nixlore.dev>
References: <452559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452559/commits/493b07c59a158bec288615e4c685fbeb5750925f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not change the output of the build.
---
 pkgs/by-name/gr/gruvbox-gtk-theme/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
index 512b1623cc88..f2ad67a9b8dd 100644
--- a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
+++ b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   fetchFromGitHub,
   sassc,
-  gnome-themes-extra,
   gtk-engine-murrine,
   unstableGitUpdater,
   colorVariants ? [ ],
@@ -80,7 +79,6 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
     propagatedUserEnvPkgs = [ gtk-engine-murrine ];
 
     nativeBuildInputs = [ sassc ];
-    buildInputs = [ gnome-themes-extra ];
 
     dontBuild = true;
 
