From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sketchybar-app-font: 3.0.20 -> 3.0.27
Date: Fri, 20 Nov 2026 10:23:16 +0000
Message-ID: <590799.patch.974fe7474f7e@nixpkgs.nixlore.dev>
In-Reply-To: <590799@nixpkgs.nixlore.dev>
References: <590799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590799/commits/974fe7474f7ee4f097a9a82dbdfacbc0a1919cb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sketchybar-app-font/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/sketchybar-app-font/package.nix b/pkgs/by-name/sk/sketchybar-app-font/package.nix
index 9e344432e910..fc35724c4b75 100644
--- a/pkgs/by-name/sk/sketchybar-app-font/package.nix
+++ b/pkgs/by-name/sk/sketchybar-app-font/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sketchybar-app-font";
-  version = "3.0.20";
+  version = "3.0.27";
 
   src = fetchFromGitHub {
     owner = "kvndrsslr";
     repo = "sketchybar-app-font";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EutIFcE3eq3Non9nEt7rYc7QHtHSmzSwwL/DkR755sQ=";
+    hash = "sha256-Aw111Sv6rnv+znU+jxgu+SbiBzYwzgno99nJTdruwdw=";
   };
 
   pnpmDeps = fetchPnpmDeps {
