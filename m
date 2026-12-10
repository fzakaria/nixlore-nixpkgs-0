From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbox: 1.4.32 -> 1.4.34
Date: Thu, 10 Dec 2026 05:41:22 +0000
Message-ID: <600172.patch.128f6723d545@nixpkgs.nixlore.dev>
In-Reply-To: <600172@nixpkgs.nixlore.dev>
References: <600172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600172/commits/128f6723d545d1283f61b4a1cbecad6b0fc79986
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index 47ae394c6513..d975c71f6997 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "buildbox";
-  version = "1.4.32";
+  version = "1.4.34";
 
   src = fetchFromGitLab {
     owner = "BuildGrid";
     repo = "buildbox/buildbox";
     tag = finalAttrs.version;
-    hash = "sha256-ZcyWIj3nPxzkXVBAgx8g5BHw2sO7DqFUQuGrXe05NWg=";
+    hash = "sha256-J6qiSQIGvE8pFW7Sq0PgtOQMuvkVNiBXbVtw2q03byI=";
   };
 
   nativeBuildInputs = [
