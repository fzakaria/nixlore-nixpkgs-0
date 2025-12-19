From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] prisma-engines_6, prisma-engines_7: remove `tomhoule` from maintainers
Date: Fri, 19 Dec 2025 13:19:31 +0000
Message-ID: <472380.patch.daeb6e4836b8@nixpkgs.nixlore.dev>
In-Reply-To: <472380@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380/commits/daeb6e4836b8cd7b0c2c21dcc06d9d615503933a
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prisma-engines_6/package.nix | 1 -
 pkgs/by-name/pr/prisma-engines_7/package.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/pr/prisma-engines_6/package.nix b/pkgs/by-name/pr/prisma-engines_6/package.nix
index 555be469683f..3796dd0c5506 100644
--- a/pkgs/by-name/pr/prisma-engines_6/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_6/package.nix
@@ -67,7 +67,6 @@ rustPlatform.buildRustPackage rec {
     platforms = lib.platforms.unix;
     mainProgram = "prisma";
     maintainers = with lib.maintainers; [
-      tomhoule
       aqrln
     ];
   };
diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
index cd6e290704d9..3db35a802baf 100644
--- a/pkgs/by-name/pr/prisma-engines_7/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_7/package.nix
@@ -58,7 +58,6 @@ rustPlatform.buildRustPackage rec {
     platforms = platforms.unix;
     mainProgram = "prisma";
     maintainers = with maintainers; [
-      tomhoule
       aqrln
     ];
   };
