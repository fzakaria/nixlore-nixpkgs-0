From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] star-history: 1.0.34 -> 1.0.35
Date: Mon, 07 Dec 2026 11:32:56 +0000
Message-ID: <598724.patch.5a7d15b8c2e7@nixpkgs.nixlore.dev>
In-Reply-To: <598724@nixpkgs.nixlore.dev>
References: <598724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598724/commits/5a7d15b8c2e71b9124b0a88d642fb95d185f216b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/star-history/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/star-history/package.nix b/pkgs/by-name/st/star-history/package.nix
index 0f3d45382ff6..6413c77b310d 100644
--- a/pkgs/by-name/st/star-history/package.nix
+++ b/pkgs/by-name/st/star-history/package.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "star-history";
-  version = "1.0.34";
+  version = "1.0.35";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-IySnZbB7eydt3xV0JzVPeiR/CkSYEZ0HGH7Kdmuq5rc=";
+    hash = "sha256-vGFbH4Y3bkmFwoO05bkU6UwrfMz1RsyLTf+W+OGLzR4=";
   };
 
-  cargoHash = "sha256-xvchzi95XCx5SIK2VYOIQFGGJ2pa2Q8RAKOAracqsuY=";
+  cargoHash = "sha256-66M1fTL+QjAvmMWH3VZ4kWBeBhLb7yUvjjCW2qOHGWw=";
 
   nativeBuildInputs = [ pkg-config ];
 
