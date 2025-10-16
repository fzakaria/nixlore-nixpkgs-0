From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite-gtk-theme: drop gnome-themes-extra dependency
Date: Thu, 16 Oct 2025 11:27:28 +0000
Message-ID: <452558.patch.936baadc02eb@nixpkgs.nixlore.dev>
In-Reply-To: <452558@nixpkgs.nixlore.dev>
References: <452558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452558/commits/936baadc02eb5f094c3ac1d1e1af2036d18a5967
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not change the output of the build.
---
 pkgs/by-name/gr/graphite-gtk-theme/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/gr/graphite-gtk-theme/package.nix b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
index e91f3485181b..7c87ce9a3d71 100644
--- a/pkgs/by-name/gr/graphite-gtk-theme/package.nix
+++ b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   fetchFromGitHub,
   gitUpdater,
-  gnome-themes-extra,
   gtk-engine-murrine,
   jdupes,
   sassc,
@@ -76,10 +75,6 @@ lib.checkListOfEnum "${pname}: theme variants"
       sassc
     ];
 
-    buildInputs = [
-      gnome-themes-extra
-    ];
-
     propagatedUserEnvPkgs = [
       gtk-engine-murrine
     ];
