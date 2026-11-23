From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-whiskers: 2.9.0 -> 2.10.0
Date: Mon, 23 Nov 2026 21:23:27 +0000
Message-ID: <592269.patch.1da3bc4817eb@nixpkgs.nixlore.dev>
In-Reply-To: <592269@nixpkgs.nixlore.dev>
References: <592269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592269/commits/1da3bc4817eb076e1d448a80f056f7fc87625516
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-whiskers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-whiskers/package.nix b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
index dcac63458ac4..dd8930dc6c32 100644
--- a/pkgs/by-name/ca/catppuccin-whiskers/package.nix
+++ b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  version = "2.9.0";
+  version = "2.10.0";
 in
 rustPlatform.buildRustPackage {
   pname = "catppuccin-whiskers";
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage {
     owner = "catppuccin";
     repo = "whiskers";
     tag = "v${version}";
-    hash = "sha256-KU2cHBtz9rdfhulINRaQm+YZ7n8OBULrSHSSxmoitnk=";
+    hash = "sha256-ca8wKCaE6S/Rqw2I1lDbNAlN/D1wHUgXzv7JIxgeOvk=";
   };
 
-  cargoHash = "sha256-40IPDdxKTWYxsCfsECsXDGwfxXiTEIelxIGAFv3xlU4=";
+  cargoHash = "sha256-IxkNPl6GkNVb/71O7wHo9Ld9E42Rx0l3SJdb1J4NoOI=";
 
   passthru.updateScript = nix-update-script { };
 
