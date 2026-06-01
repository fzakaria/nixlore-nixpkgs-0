From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmm: 0.3.0 -> 0.3.1
Date: Mon, 01 Jun 2026 20:55:46 +0000
Message-ID: <526861.patch.ad64815fc282@nixpkgs.nixlore.dev>
In-Reply-To: <526861@nixpkgs.nixlore.dev>
References: <526861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526861/commits/ad64815fc28223e74e5fa709e8774d63c4c688a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bm/bmm/package.nix b/pkgs/by-name/bm/bmm/package.nix
index a73dff2e6f5b..24d8cd7e1ac6 100644
--- a/pkgs/by-name/bm/bmm/package.nix
+++ b/pkgs/by-name/bm/bmm/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bmm";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "dhth";
     repo = "bmm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sfAUvvZ/LKOXfnA0PB3LRbPHYoA+FJV4frYU+BpC6WI=";
+    hash = "sha256-SASf13BFNz4ZlKJJk6O/Euv+wA26ov0QKsaEKRc24d0=";
   };
 
-  cargoHash = "sha256-+o8bYi4Pe9zwiDBUMllpF+my7gp3iLX0+DntFtN7PoI=";
+  cargoHash = "sha256-AOGNMFAr32WZnyw5nNQa6svLpSc3UQonZ7RjZ5zap1I=";
 
   doInstallCheck = true;
 
