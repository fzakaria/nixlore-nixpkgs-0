From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbtree: 0.1.1 -> 0.1.2
Date: Mon, 09 Nov 2026 20:09:21 +0000
Message-ID: <585671.patch.6b6a71f48697@nixpkgs.nixlore.dev>
In-Reply-To: <585671@nixpkgs.nixlore.dev>
References: <585671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585671/commits/6b6a71f486972bfbf427f7c4a7412ad2c0d34269
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbtree/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usbtree/package.nix b/pkgs/by-name/us/usbtree/package.nix
index be4c61f72ea1..81bb81b1b001 100644
--- a/pkgs/by-name/us/usbtree/package.nix
+++ b/pkgs/by-name/us/usbtree/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usbtree";
-  version = "0.1.1";
+  version = "0.1.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gnomeria";
     repo = "usbtree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-780SdrC2vaLQKJElabevYifBSv1WUOwjqYfbj7Fsm3E=";
+    hash = "sha256-jpOFKNauivxE+gs7geqgyoCYUS1/4MYkzs20BxeJAQQ=";
   };
 
-  cargoHash = "sha256-6uP2YuPeZVZa+AKOyki+hgvE28+yWkPvpt+QifFOxgo=";
+  cargoHash = "sha256-eo2+4PnXX9hi+BJVepXpme2INZDhRxDY5EV3wRIruGY=";
 
   passthru.updateScript = nix-update-script { };
 
