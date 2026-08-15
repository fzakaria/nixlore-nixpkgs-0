From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbtree: 0.1.0 -> 0.1.1
Date: Sat, 15 Aug 2026 18:40:59 +0000
Message-ID: <553060.patch.f051f5766d44@nixpkgs.nixlore.dev>
In-Reply-To: <553060@nixpkgs.nixlore.dev>
References: <553060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553060/commits/f051f5766d44d3a7d5e80dafdf1621df7777db9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbtree/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usbtree/package.nix b/pkgs/by-name/us/usbtree/package.nix
index 062072ce8d4a..be4c61f72ea1 100644
--- a/pkgs/by-name/us/usbtree/package.nix
+++ b/pkgs/by-name/us/usbtree/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usbtree";
-  version = "0.1.0";
+  version = "0.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gnomeria";
     repo = "usbtree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-52Ppiv2bYLJR4/h0gyxfBtRnyCQkfNBmCNyr5hWe3uY=";
+    hash = "sha256-780SdrC2vaLQKJElabevYifBSv1WUOwjqYfbj7Fsm3E=";
   };
 
-  cargoHash = "sha256-ux1S/0pu7at3UyYiWLpCsrxtd/Hoqf8l9Egp4HIHogY=";
+  cargoHash = "sha256-6uP2YuPeZVZa+AKOyki+hgvE28+yWkPvpt+QifFOxgo=";
 
   passthru.updateScript = nix-update-script { };
 
