From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderkittens: 0-unstable-2026-08-18 -> 0-unstable-2026-08-27
Date: Sat, 29 Aug 2026 12:18:09 +0000
Message-ID: <557680.patch.eee7a2838147@nixpkgs.nixlore.dev>
In-Reply-To: <557680@nixpkgs.nixlore.dev>
References: <557680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557680/commits/eee7a28381472e54ce43627859fdbed3d89bf324
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunderkittens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thunderkittens/package.nix b/pkgs/by-name/th/thunderkittens/package.nix
index a27a39d0e8f0..f13d5024f4a1 100644
--- a/pkgs/by-name/th/thunderkittens/package.nix
+++ b/pkgs/by-name/th/thunderkittens/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "thunderkittens";
-  version = "0-unstable-2026-08-18";
+  version = "0-unstable-2026-08-27";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,8 +15,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "HazyResearch";
     repo = "ThunderKittens";
-    rev = "0230013a72b51338a137b50f69538ec69d4d4675";
-    hash = "sha256-lo+3k8WLpEXhRM+0k4OD8lMngoHUi+WKdWnAjqw1Dzk=";
+    rev = "be0e7e57e90858dfa2bbeab7296ff252755f8a37";
+    hash = "sha256-W/FfJlO0wiGYfdNC5Ef/ipRq7n5SIjnN5eF5YGf6hTQ=";
   };
 
   dontBuild = true;
