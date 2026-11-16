From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semantic-release: 25.0.9 -> 26.0.1
Date: Mon, 16 Nov 2026 17:23:48 +0000
Message-ID: <589101.patch.3eefe031355e@nixpkgs.nixlore.dev>
In-Reply-To: <589101@nixpkgs.nixlore.dev>
References: <589101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589101/commits/3eefe031355e28b71577c49aa9888ab2f6c8aec1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semantic-release/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/semantic-release/package.nix b/pkgs/by-name/se/semantic-release/package.nix
index e8b440d23d78..0dadd1e500a4 100644
--- a/pkgs/by-name/se/semantic-release/package.nix
+++ b/pkgs/by-name/se/semantic-release/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "semantic-release";
-  version = "25.0.9";
+  version = "26.0.1";
 
   src = fetchFromGitHub {
     owner = "semantic-release";
     repo = "semantic-release";
     rev = "v${version}";
-    hash = "sha256-ZDJ9yoZovMR+C9LJOqa4PhHG/TnUGfDv0stXmcm3wmc=";
+    hash = "sha256-pQ2KdUxcd4ccpXKQmL8bwPOP8G7p2yhZtSfBqFyHSL0=";
   };
 
-  npmDepsHash = "sha256-De5kBSqArFMczd6e/dgMQIRF8jAn3+2V5PQ6tS09TKI=";
+  npmDepsHash = "sha256-HL8jVjSW7BXISzy8SaFnzTahLS+gU2+CgaN+FYFoM7E=";
 
   dontNpmBuild = true;
 
