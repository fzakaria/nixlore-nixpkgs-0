From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] maintainers: drop slam-bert
Date: Tue, 25 Nov 2025 18:48:21 +0000
Message-ID: <465018.patch.8d4ee719c197@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/8d4ee719c197d5d3da28318246b03ebda5f4e05d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2024.
---
 maintainers/maintainer-list.nix | 5 -----
 pkgs/by-name/rm/rmg/package.nix | 1 -
 2 files changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23846f3406a2..8738f5b07f0f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24374,11 +24374,6 @@
     githubId = 116099351;
     name = "Skylar";
   };
-  slam-bert = {
-    github = "slam-bert";
-    githubId = 106779009;
-    name = "Slambert";
-  };
   slashformotion = {
     github = "slashformotion";
     githubId = 45801817;
diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index fe3fd28bae09..12fd27a84364 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -101,6 +101,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = if withAngrylionRdpPlus then lib.licenses.unfree else lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     mainProgram = "RMG";
-    maintainers = with lib.maintainers; [ slam-bert ];
   };
 })
