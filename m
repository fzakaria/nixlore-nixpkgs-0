From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sql-studio: 0.1.53 -> 0.1.54
Date: Sun, 15 Nov 2026 22:46:51 +0000
Message-ID: <588785.patch.e832682c1497@nixpkgs.nixlore.dev>
In-Reply-To: <588785@nixpkgs.nixlore.dev>
References: <588785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588785/commits/e832682c14970087b0e227f0c9d1021c627192ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sql-studio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sq/sql-studio/package.nix b/pkgs/by-name/sq/sql-studio/package.nix
index 2770cfc07604..c2a0517178b9 100644
--- a/pkgs/by-name/sq/sql-studio/package.nix
+++ b/pkgs/by-name/sq/sql-studio/package.nix
@@ -11,19 +11,19 @@
 }:
 let
   pname = "sql-studio";
-  version = "0.1.53";
+  version = "0.1.54";
 
   src = fetchFromGitHub {
     owner = "frectonz";
     repo = "sql-studio";
     tag = version;
-    hash = "sha256-8QUXe3ooaeFoW175OGSutI93iqH5L+7aerq+tmxgwa8=";
+    hash = "sha256-va1YSbbzrqOb1/CrQ9365zPinBI99tfL8xQmJ0EB4O8=";
   };
 
   ui = buildNpmPackage {
     pname = "sql-studio-ui";
     inherit version src;
-    npmDepsHash = "sha256-2maxrXiRBnKG7OZKmo1Xx4EY49FV+F8PEqAUu2Jtw/E=";
+    npmDepsHash = "sha256-kGwzNCb2LiPmzzgLYZl62CRGlKCK6BUW1b7Zzf3NT1c=";
     sourceRoot = "${src.name}/ui";
     installPhase = ''
       runHook preInstall
@@ -37,7 +37,7 @@ in
 rustPlatform.buildRustPackage {
   inherit pname version src;
 
-  cargoHash = "sha256-hg2OqIY4fRK4BLjuJXxn0h6+VtLS5/bZhVDSUQoVRjo=";
+  cargoHash = "sha256-Cw8Y1cTc9pSRhS/SAIkv5sa0DS3aS23P2PsoJMRoYiM=";
 
   nativeBuildInputs = [ pkg-config ];
 
