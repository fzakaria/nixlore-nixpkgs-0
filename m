From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] better-commits: 1.26.0 -> 1.26.1
Date: Sun, 30 Aug 2026 09:37:54 +0000
Message-ID: <557950.patch.685dfe71424f@nixpkgs.nixlore.dev>
In-Reply-To: <557950@nixpkgs.nixlore.dev>
References: <557950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557950/commits/685dfe71424f9e734aae689b18c6919068e75f48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/better-commits/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/better-commits/package.nix b/pkgs/by-name/be/better-commits/package.nix
index 8cc3900fe1a9..48e8ad74265b 100644
--- a/pkgs/by-name/be/better-commits/package.nix
+++ b/pkgs/by-name/be/better-commits/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "better-commits";
-  version = "1.26.0";
+  version = "1.26.1";
 
   src = fetchFromGitHub {
     owner = "Everduin94";
     repo = "better-commits";
     tag = "v${version}";
-    hash = "sha256-jlyZD6ceqLQS02ttz8pU2aMj8eT1cTuJx91rr73U/8Y=";
+    hash = "sha256-WSsCrjJwWYALJ0Ckldw2vAPzB5ZJ3p7xcOgQGIMHnF8=";
   };
 
-  npmDepsHash = "sha256-y7jj9kAmubZJQJeviItLhkZ/2YHrgD+Lh+cTeTgwFN0=";
+  npmDepsHash = "sha256-N6B9wVxc14W7KN24bBYj0G+YRT4xSCr0X3bYs1Gusj8=";
 
   passthru.updateScript = nix-update-script { };
 
