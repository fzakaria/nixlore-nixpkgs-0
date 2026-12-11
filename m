From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sketchybar-app-font: 3.0.37 -> 3.0.46
Date: Fri, 11 Dec 2026 09:25:40 +0000
Message-ID: <600700.patch.1ebf341cafb7@nixpkgs.nixlore.dev>
In-Reply-To: <600700@nixpkgs.nixlore.dev>
References: <600700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600700/commits/1ebf341cafb7c58d7edc27903b728d8e2c047bad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sketchybar-app-font/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/sketchybar-app-font/package.nix b/pkgs/by-name/sk/sketchybar-app-font/package.nix
index 5324858565fd..0a6afd48a644 100644
--- a/pkgs/by-name/sk/sketchybar-app-font/package.nix
+++ b/pkgs/by-name/sk/sketchybar-app-font/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sketchybar-app-font";
-  version = "3.0.37";
+  version = "3.0.46";
 
   src = fetchFromGitHub {
     owner = "kvndrsslr";
     repo = "sketchybar-app-font";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JhhmNWE3l2kJqIVRCpFy5EhSY8qGbBbgzRJ2ZFIfK5M=";
+    hash = "sha256-2l+6WadBX1TqOpwLHxRbEGNTUftKMlSTOdLd1WV6NZg=";
   };
 
   pnpmDeps = fetchPnpmDeps {
