From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-features-manager: fix meta.mainProgram and description
Date: Mon, 22 Dec 2025 09:24:47 +0000
Message-ID: <473220.patch.de0c913b7638@nixpkgs.nixlore.dev>
In-Reply-To: <473220@nixpkgs.nixlore.dev>
References: <473220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473220/commits/de0c913b7638360f2dc9d46f3d53d6ac9038709f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1150312dbf95edae0049e224ff5b1c70c66d661)
---
 pkgs/by-name/ca/cargo-features-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-features-manager/package.nix b/pkgs/by-name/ca/cargo-features-manager/package.nix
index 83c44c0c7562..9ec898dd9365 100644
--- a/pkgs/by-name/ca/cargo-features-manager/package.nix
+++ b/pkgs/by-name/ca/cargo-features-manager/package.nix
@@ -17,11 +17,11 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-1/bCyScvWQYeGZRitvksww4uvrzhifRBYcYPgGY2GRo=";
 
   meta = {
-    description = "Command-line tool for managing Architectural Decision Records";
+    description = "TUI-like cli tool to manage the features of your rust-projects dependencies";
     homepage = "https://github.com/ToBinio/cargo-features-manager";
     changelog = "https://github.com/ToBinio/cargo-features-manager/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
-    mainProgram = "cargo-features-manager";
+    mainProgram = "cargo-features";
   };
 }
