From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-gtk-theme: drop gnome-themes-extra dependency
Date: Wed, 15 Oct 2025 13:00:12 +0000
Message-ID: <452253.patch.d1df8907428d@nixpkgs.nixlore.dev>
In-Reply-To: <452253@nixpkgs.nixlore.dev>
References: <452253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452253/commits/d1df8907428d8bff6f7aceca50be5e589a1ea0c1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not change the output of the build.
---
 pkgs/by-name/fl/fluent-gtk-theme/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-gtk-theme/package.nix b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
index a2dc6a21bf3a..5bbc44052e29 100644
--- a/pkgs/by-name/fl/fluent-gtk-theme/package.nix
+++ b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   fetchFromGitHub,
   gitUpdater,
-  gnome-themes-extra,
   gtk-engine-murrine,
   jdupes,
   sassc,
@@ -74,8 +73,6 @@ lib.checkListOfEnum "${pname}: theme variants"
       sassc
     ];
 
-    buildInputs = [ gnome-themes-extra ];
-
     propagatedUserEnvPkgs = [ gtk-engine-murrine ];
 
     postPatch = ''
