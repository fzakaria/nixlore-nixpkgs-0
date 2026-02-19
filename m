From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] prisma-engines_6, prisma-engines_7: remove `tomhoule` from maintainers
Date: Thu, 19 Feb 2026 14:31:47 +0000
Message-ID: <492116.patch.a69297ce580d@nixpkgs.nixlore.dev>
In-Reply-To: <492116@nixpkgs.nixlore.dev>
References: <492116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492116/commits/a69297ce580d75efb3ae54ba65381c7ad573820d
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit daeb6e4836b8cd7b0c2c21dcc06d9d615503933a)
---
 pkgs/by-name/pr/prisma-engines_6/package.nix | 1 -
 pkgs/by-name/pr/prisma-engines_7/package.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/pr/prisma-engines_6/package.nix b/pkgs/by-name/pr/prisma-engines_6/package.nix
index 3a564ac31c0f..22460d52e8a4 100644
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
