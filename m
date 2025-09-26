From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] ludusavi: add maintainer iedame
Date: Fri, 26 Sep 2025 00:10:57 +0000
Message-ID: <446194.patch.61a15fd5d489@nixpkgs.nixlore.dev>
In-Reply-To: <446194@nixpkgs.nixlore.dev>
References: <446194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446194/commits/61a15fd5d489131d07f3382bef4c534b72442bcf
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8701374136e6917d1ec57cdeda586b3a029e4696)
---
 pkgs/by-name/lu/ludusavi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 137b8bfe2d18..1088ab39acc5 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -125,6 +125,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       pasqui23
       megheaiulian
+      iedame
     ];
     mainProgram = "ludusavi";
   };
