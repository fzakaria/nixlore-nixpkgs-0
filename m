From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop giogadi
Date: Wed, 21 Oct 2026 22:15:56 +0000
Message-ID: <577063.patch.027f85416240@nixpkgs.nixlore.dev>
In-Reply-To: <577063@nixpkgs.nixlore.dev>
References: <577063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577063/commits/027f854162404ecd314c35691b33bb9fbb18c0b8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2018, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix          | 6 ------
 pkgs/by-name/ce/ceres-solver/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..1a4da0001ded 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10661,12 +10661,6 @@
     github = "giodamelio";
     githubId = 441646;
   };
-  giogadi = {
-    email = "lgtorres42@gmail.com";
-    github = "giogadi";
-    githubId = 1713676;
-    name = "Luis G. Torres";
-  };
   giomf = {
     name = "giomf";
     github = "giomf";
diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
index 597f71db131a..7637ea83964e 100644
--- a/pkgs/by-name/ce/ceres-solver/package.nix
+++ b/pkgs/by-name/ce/ceres-solver/package.nix
@@ -131,7 +131,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     homepage = "http://ceres-solver.org";
     downloadPage = "https://github.com/ceres-solver/ceres-solver";
     teams = [ lib.teams.cuda ];
-    maintainers = with lib.maintainers; [ giogadi ];
     platforms = lib.platforms.unix;
   };
 })
