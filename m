From: "drew-dirac" <drew@diracinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove drew-dirac
Date: Fri, 14 Aug 2026 17:59:28 +0000
Message-ID: <552721.patch.b6f184834019@nixpkgs.nixlore.dev>
In-Reply-To: <552721@nixpkgs.nixlore.dev>
References: <552721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552721/commits/b6f1848340197645f3df2d5ab4ec25eb03a4948b
X-GitHub-Login: drew-dirac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (gpt-5.6-sol)
---
 maintainers/maintainer-list.nix  | 6 ------
 pkgs/by-name/cg/cgal/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1a39ae78c427..b1de9ccd67ef 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7597,12 +7597,6 @@
     githubId = 81854406;
     name = "Chew Cheng Hong";
   };
-  drew-dirac = {
-    email = "drew@diracinc.com";
-    github = "drew-dirac";
-    githubId = 187309685;
-    name = "Drew Council";
-  };
   drperceptron = {
     github = "drperceptron";
     githubId = 92106371;
diff --git a/pkgs/by-name/cg/cgal/package.nix b/pkgs/by-name/cg/cgal/package.nix
index f49fbddeae49..606d37b70376 100644
--- a/pkgs/by-name/cg/cgal/package.nix
+++ b/pkgs/by-name/cg/cgal/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       raskin
-      drew-dirac
       ylannl
     ];
   };
