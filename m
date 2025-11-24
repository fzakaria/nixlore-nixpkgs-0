From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylance-cli: 0.7.1 -> 0.7.2
Date: Mon, 24 Nov 2025 03:34:25 +0000
Message-ID: <464450.patch.ab81d76efde4@nixpkgs.nixlore.dev>
In-Reply-To: <464450@nixpkgs.nixlore.dev>
References: <464450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464450/commits/ab81d76efde40c349fd8dd1dacf5d4d9adafb79b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylance-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylance-cli/package.nix b/pkgs/by-name/st/stylance-cli/package.nix
index 1dabebb06908..77d9de9dce08 100644
--- a/pkgs/by-name/st/stylance-cli/package.nix
+++ b/pkgs/by-name/st/stylance-cli/package.nix
@@ -5,14 +5,14 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "stylance-cli";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-Cdv+Lz+l0+8Jdk9stHACXDbUPedM/YryDMExdsqVvsU=";
+    hash = "sha256-ry/F1BbQKBkR06bwrmB/+y2XuUsREZNWhpTt4d9t9OM=";
   };
 
-  cargoHash = "sha256-cwgR5AHCeS9YkaJlyFxvEOrBXg7/tXNGXgtSEPHAwm4=";
+  cargoHash = "sha256-Xmfkk6sr4lAtD28PhUOMEax7aj4fCCJ90Aubobd2gOM=";
 
   meta = {
     description = "Library and cli tool for working with scoped CSS in rust";
