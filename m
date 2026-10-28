From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: remove knarkzel
Date: Wed, 28 Oct 2026 09:36:38 +0000
Message-ID: <579984.patch.fa81c232072e@nixpkgs.nixlore.dev>
In-Reply-To: <579984@nixpkgs.nixlore.dev>
References: <579984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579984/commits/fa81c232072eeb9a76f465e117778d6e6fdc6901
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 maintainers/maintainer-list.nix                | 6 ------
 pkgs/by-name/he/headphones-toolbox/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 09a576f9a1b8..f6edafc4cc9b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15561,12 +15561,6 @@
     github = "KnairdA";
     githubId = 498373;
   };
-  knarkzel = {
-    email = "knarkzel@gmail.com";
-    name = "Knarkzel";
-    github = "svelterust";
-    githubId = 85593302;
-  };
   knightfemale = {
     email = "2067834160@qq.com";
     github = "knightfemale";
diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
index d5e6b9565523..28787c3bc3b3 100644
--- a/pkgs/by-name/he/headphones-toolbox/package.nix
+++ b/pkgs/by-name/he/headphones-toolbox/package.nix
@@ -52,7 +52,6 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "headphones-toolbox";
     maintainers = with lib.maintainers; [
       flacks
-      knarkzel
       nyabinary
     ];
     platforms = lib.platforms.linux;
