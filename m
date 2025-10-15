From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] colloid-gtk-theme: drop gnome-themes-extra dependency
Date: Wed, 15 Oct 2025 08:12:51 +0000
Message-ID: <452189.patch.4b568a932bfc@nixpkgs.nixlore.dev>
In-Reply-To: <452189@nixpkgs.nixlore.dev>
References: <452189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452189/commits/4b568a932bfc0be1ae15c0a271768b389e5ca649
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not change the output of the build.
---
 pkgs/by-name/co/colloid-gtk-theme/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/co/colloid-gtk-theme/package.nix b/pkgs/by-name/co/colloid-gtk-theme/package.nix
index cfb00d16cabc..cf46832fb14b 100644
--- a/pkgs/by-name/co/colloid-gtk-theme/package.nix
+++ b/pkgs/by-name/co/colloid-gtk-theme/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gnome-themes-extra,
   gtk-engine-murrine,
   jdupes,
   sassc,
@@ -71,10 +70,6 @@ lib.checkListOfEnum "colloid-gtk-theme: theme variants"
       sassc
     ];
 
-    buildInputs = [
-      gnome-themes-extra
-    ];
-
     propagatedUserEnvPkgs = [
       gtk-engine-murrine
     ];
