From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] maintainers: drop vidbina
Date: Tue, 25 Nov 2025 18:48:31 +0000
Message-ID: <465018.patch.c3f0cefacc80@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/c3f0cefacc801e45b37d43a94bd932b5362f3533
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2021.
---
 maintainers/maintainer-list.nix                           | 6 ------
 nixos/modules/programs/digitalbitbox/default.nix          | 1 -
 pkgs/applications/misc/digitalbitbox/default.nix          | 3 ---
 pkgs/applications/science/electronics/bitscope/common.nix | 3 ---
 pkgs/by-name/ch/checkmake/package.nix                     | 1 -
 pkgs/by-name/ga/ganttproject-bin/package.nix              | 1 -
 pkgs/by-name/gh/ghorg/package.nix                         | 1 -
 7 files changed, 16 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b7739b0ec848..bb442a17baf2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27447,12 +27447,6 @@
     github = "victormeriqui";
     githubId = 1396008;
   };
-  vidbina = {
-    email = "vid@bina.me";
-    github = "vidbina";
-    githubId = 335406;
-    name = "David Asabina";
-  };
   videl = {
     email = "thibaut.smith@mailbox.org";
     github = "videl";
diff --git a/nixos/modules/programs/digitalbitbox/default.nix b/nixos/modules/programs/digitalbitbox/default.nix
index 73cce23bbaed..f5cb66e2d45b 100644
--- a/nixos/modules/programs/digitalbitbox/default.nix
+++ b/nixos/modules/programs/digitalbitbox/default.nix
@@ -36,6 +36,5 @@ in
 
   meta = {
     doc = ./default.md;
-    maintainers = with lib.maintainers; [ vidbina ];
   };
 }
diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
index be81fe704dca..fd805af2cdea 100644
--- a/pkgs/applications/misc/digitalbitbox/default.nix
+++ b/pkgs/applications/misc/digitalbitbox/default.nix
@@ -150,9 +150,6 @@ mkDerivation rec {
     '';
     homepage = "https://digitalbitbox.com/";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      vidbina
-    ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/applications/science/electronics/bitscope/common.nix b/pkgs/applications/science/electronics/bitscope/common.nix
index 890c4cb653e6..b5981e33d2a4 100644
--- a/pkgs/applications/science/electronics/bitscope/common.nix
+++ b/pkgs/applications/science/electronics/bitscope/common.nix
@@ -36,9 +36,6 @@ let
         sourceProvenance = with sourceTypes; [ binaryNativeCode ];
         license = licenses.unfree;
         platforms = [ "x86_64-linux" ];
-        maintainers = with maintainers; [
-          vidbina
-        ];
       }
       // (attrs.meta or { });
 
diff --git a/pkgs/by-name/ch/checkmake/package.nix b/pkgs/by-name/ch/checkmake/package.nix
index 51b9fc954e64..c86964de7c83 100644
--- a/pkgs/by-name/ch/checkmake/package.nix
+++ b/pkgs/by-name/ch/checkmake/package.nix
@@ -53,7 +53,6 @@ buildGoModule rec {
     homepage = "https://github.com/mrtazz/checkmake";
     changelog = "https://github.com/mrtazz/checkmake/releases/tag/${src.rev}";
     license = licenses.mit;
-    maintainers = with maintainers; [ vidbina ];
     longDescription = ''
       checkmake is an experimental tool for linting and checking
       Makefiles. It may not do what you want it to.
diff --git a/pkgs/by-name/ga/ganttproject-bin/package.nix b/pkgs/by-name/ga/ganttproject-bin/package.nix
index b8ba41626fc5..b0de72844856 100644
--- a/pkgs/by-name/ga/ganttproject-bin/package.nix
+++ b/pkgs/by-name/ga/ganttproject-bin/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation rec {
     # ‘GPL3-compatible’. See ${downloadPage} for detailed information.
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = [ maintainers.vidbina ];
     mainProgram = "ganttproject";
   };
 }
diff --git a/pkgs/by-name/gh/ghorg/package.nix b/pkgs/by-name/gh/ghorg/package.nix
index 9c6a17316633..27bb61be7a3b 100644
--- a/pkgs/by-name/gh/ghorg/package.nix
+++ b/pkgs/by-name/gh/ghorg/package.nix
@@ -49,7 +49,6 @@ buildGoModule rec {
     '';
     homepage = "https://github.com/gabrie30/ghorg";
     license = licenses.asl20;
-    maintainers = with maintainers; [ vidbina ];
     mainProgram = "ghorg";
   };
 }
