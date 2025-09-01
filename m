From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] maintainers: drop hikari
Date: Mon, 01 Sep 2025 07:26:02 +0000
Message-ID: <439095.patch.3a27e7cb4ad0@nixpkgs.nixlore.dev>
In-Reply-To: <439095@nixpkgs.nixlore.dev>
References: <439095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439095/commits/3a27e7cb4ad09c6edc3ed226e2e17f2dda5af87a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub account doesn't exist anymore. Note: There is a *new* GitHub
account with the same name, but the ID is different.

Commit c48aae965e046dc41d11fc58234ce48dece3b385 introduced this
maintainer in 2023, but the new account was only created in 2024.

(cherry picked from commit 63c23752b2d6c5f8330cd75006cdd1e727571fdb)
---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/data/themes/lightly-boehs/default.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a5890d0f3271..df27b788cea4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9937,12 +9937,6 @@
     github = "higebu";
     githubId = 733288;
   };
-  hikari = {
-    email = "HikariNee@protonmail.com";
-    github = "HikariNee";
-    githubId = 72349937;
-    name = "Hikari";
-  };
   hirenashah = {
     email = "hiren@hiren.io";
     github = "hirenashah";
diff --git a/pkgs/data/themes/lightly-boehs/default.nix b/pkgs/data/themes/lightly-boehs/default.nix
index 145b7a22037d..135fd633f51b 100644
--- a/pkgs/data/themes/lightly-boehs/default.nix
+++ b/pkgs/data/themes/lightly-boehs/default.nix
@@ -38,7 +38,6 @@ mkDerivation {
     mainProgram = "lightly-settings5";
     homepage = "https://github.com/boehs/Lightly";
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.hikari ];
     platforms = platforms.all;
   };
 }
