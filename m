From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbtree: 0.1.2 -> 0.1.4
Date: Wed, 02 Dec 2026 01:54:16 +0000
Message-ID: <596374.patch.149710bdd6f2@nixpkgs.nixlore.dev>
In-Reply-To: <596374@nixpkgs.nixlore.dev>
References: <596374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596374/commits/149710bdd6f2e08eb32c606317870c29c5d994b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbtree/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usbtree/package.nix b/pkgs/by-name/us/usbtree/package.nix
index 81bb81b1b001..2f5d07cf4821 100644
--- a/pkgs/by-name/us/usbtree/package.nix
+++ b/pkgs/by-name/us/usbtree/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usbtree";
-  version = "0.1.2";
+  version = "0.1.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gnomeria";
     repo = "usbtree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jpOFKNauivxE+gs7geqgyoCYUS1/4MYkzs20BxeJAQQ=";
+    hash = "sha256-nplwuiMSX1UuUXlZGbhT4JL0uzGyzGXuRYyzbfKBOi8=";
   };
 
-  cargoHash = "sha256-eo2+4PnXX9hi+BJVepXpme2INZDhRxDY5EV3wRIruGY=";
+  cargoHash = "sha256-b3ycFrakCQlcCvJ7I5vZ7d2pZV4dBJR0oY0bGSayCYY=";
 
   passthru.updateScript = nix-update-script { };
 
