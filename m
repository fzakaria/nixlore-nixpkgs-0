From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-hack: 0.6.46 -> 0.6.47
Date: Sat, 05 Dec 2026 17:22:05 +0000
Message-ID: <598034.patch.bc24ac7cb225@nixpkgs.nixlore.dev>
In-Reply-To: <598034@nixpkgs.nixlore.dev>
References: <598034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598034/commits/bc24ac7cb225f50616d7c950fa9abef1287b16ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-hack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-hack/package.nix b/pkgs/by-name/ca/cargo-hack/package.nix
index c152d54a3f5a..20148aeba410 100644
--- a/pkgs/by-name/ca/cargo-hack/package.nix
+++ b/pkgs/by-name/ca/cargo-hack/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-hack";
-  version = "0.6.46";
+  version = "0.6.47";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Y4fXldVLvzSIz7AbMaqYWF0NgbAwsUIOCjqxJKn/5fY=";
+    hash = "sha256-iKFGQ7A1JJMQojdRslzjHNKl2v2QVw3RnWoWsYYckJo=";
   };
 
-  cargoHash = "sha256-RixDrDyMzCk+dlfzApeXMnpCYuvrcEktc5Yfi3YZt2A=";
+  cargoHash = "sha256-TCyHpRIvi8CUPra+l6YRJb4vrrm6y92zaUssPj+wwpw=";
 
   # some necessary files are absent in the crate version
   doCheck = false;
