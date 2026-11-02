From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-hack: 0.6.45 -> 0.6.46
Date: Mon, 02 Nov 2026 07:01:45 +0000
Message-ID: <582112.patch.4b4e120c5d7b@nixpkgs.nixlore.dev>
In-Reply-To: <582112@nixpkgs.nixlore.dev>
References: <582112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582112/commits/4b4e120c5d7bfa4b0c8066d23d217515301c4b55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-hack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-hack/package.nix b/pkgs/by-name/ca/cargo-hack/package.nix
index 8b820ec01132..09cadc1193e4 100644
--- a/pkgs/by-name/ca/cargo-hack/package.nix
+++ b/pkgs/by-name/ca/cargo-hack/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-hack";
-  version = "0.6.45";
+  version = "0.6.46";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-WehLSSE1g6mu8GNJQzyVeu80pqswE+SModgwOAP//bE=";
+    hash = "sha256-Y4fXldVLvzSIz7AbMaqYWF0NgbAwsUIOCjqxJKn/5fY=";
   };
 
-  cargoHash = "sha256-YlM89NaI+9iDb4KiTYAhCJtN3G+j6q44xo79ZcyKr6M=";
+  cargoHash = "sha256-RixDrDyMzCk+dlfzApeXMnpCYuvrcEktc5Yfi3YZt2A=";
 
   # some necessary files are absent in the crate version
   doCheck = false;
