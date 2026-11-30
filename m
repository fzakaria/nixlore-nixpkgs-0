From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sketchybar-app-font: 3.0.27 -> 3.0.37
Date: Mon, 30 Nov 2026 23:59:54 +0000
Message-ID: <595865.patch.24768bfd9a1c@nixpkgs.nixlore.dev>
In-Reply-To: <595865@nixpkgs.nixlore.dev>
References: <595865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595865/commits/24768bfd9a1cf6d10a378a445c83129bc24fa1e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sketchybar-app-font/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/sketchybar-app-font/package.nix b/pkgs/by-name/sk/sketchybar-app-font/package.nix
index fc35724c4b75..5324858565fd 100644
--- a/pkgs/by-name/sk/sketchybar-app-font/package.nix
+++ b/pkgs/by-name/sk/sketchybar-app-font/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sketchybar-app-font";
-  version = "3.0.27";
+  version = "3.0.37";
 
   src = fetchFromGitHub {
     owner = "kvndrsslr";
     repo = "sketchybar-app-font";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Aw111Sv6rnv+znU+jxgu+SbiBzYwzgno99nJTdruwdw=";
+    hash = "sha256-JhhmNWE3l2kJqIVRCpFy5EhSY8qGbBbgzRJ2ZFIfK5M=";
   };
 
   pnpmDeps = fetchPnpmDeps {
