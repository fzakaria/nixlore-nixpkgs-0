From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] catppuccin-whiskers: 2.5.1 -> 2.9.0
Date: Sat, 21 Mar 2026 10:59:53 +0000
Message-ID: <501906.patch.9062f2040d7c@nixpkgs.nixlore.dev>
In-Reply-To: <501906@nixpkgs.nixlore.dev>
References: <501906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501906/commits/9062f2040d7c236a849b1809e2df3d3ef71a4c54
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/catppuccin/whiskers/compare/v2.5.1...v2.9.0
---
 pkgs/by-name/ca/catppuccin-whiskers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-whiskers/package.nix b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
index d3ad5a0bca9f..72a20c533737 100644
--- a/pkgs/by-name/ca/catppuccin-whiskers/package.nix
+++ b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
 }:
 let
-  version = "2.5.1";
+  version = "2.9.0";
 in
 rustPlatform.buildRustPackage {
   pname = "catppuccin-whiskers";
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage {
     owner = "catppuccin";
     repo = "whiskers";
     tag = "v${version}";
-    hash = "sha256-OLEXy9MCrPQu1KWICsYhe/ayVqxkYIFwyJoJhgiNDz4=";
+    hash = "sha256-KU2cHBtz9rdfhulINRaQm+YZ7n8OBULrSHSSxmoitnk=";
   };
 
-  cargoHash = "sha256-CVg7kcOTRa8KfDwiJHQhTPQfK6g3jOMa4h/BCUo3ehw=";
+  cargoHash = "sha256-40IPDdxKTWYxsCfsECsXDGwfxXiTEIelxIGAFv3xlU4=";
 
   meta = {
     homepage = "https://github.com/catppuccin/whiskers";
