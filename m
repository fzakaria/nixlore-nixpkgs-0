From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] twenty: 2.53.1 -> 2.54.0
Date: Mon, 30 Nov 2026 20:10:44 +0000
Message-ID: <595770.patch.b913084ee976@nixpkgs.nixlore.dev>
In-Reply-To: <595770@nixpkgs.nixlore.dev>
References: <595770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595770/commits/b913084ee976b8b51c09bf71be6e03c95d70c9d6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6da4fb9a1940956cff5d0578d229e8f0e483d2c)
---
 pkgs/by-name/tw/twenty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twenty/package.nix b/pkgs/by-name/tw/twenty/package.nix
index 601c27abeea9..dbe518b8c651 100644
--- a/pkgs/by-name/tw/twenty/package.nix
+++ b/pkgs/by-name/tw/twenty/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "twenty";
-  version = "2.53.1";
+  version = "2.54.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "twentyhq";
     repo = "twenty";
     tag = "twenty/v${finalAttrs.version}";
-    hash = "sha256-oKb5Ax0/fRicXcceEJPOp8EM6ZLxWL6qJS/A6AMleF8=";
+    hash = "sha256-SuJzNUpwjQKQImIk9Ql+qrl47Rzmbh0WDjMaWyRxlxU=";
   };
 
   postPatch = ''
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-G6XP/ByEDQ+6fBEEbAgVx8DWvhxqfanW02p9xIRnako=";
+    hash = "sha256-vMNw1/FG0PZbUv2ixtVtJ/Y9X0OIbpupKXlcX4HGhfQ=";
   };
 
   preBuild = ''
