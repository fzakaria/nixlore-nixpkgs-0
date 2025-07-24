From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: 0-unstable-2025-07-15 -> 0-unstable-2025-07-24
Date: Thu, 24 Jul 2025 16:04:04 +0000
Message-ID: <428101.patch.3947ffbc680d@nixpkgs.nixlore.dev>
In-Reply-To: <428101@nixpkgs.nixlore.dev>
References: <428101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428101/commits/3947ffbc680d5479d53fb135364ed1f7162fe15f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index 7f358d13deda..37afc155c141 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -21,12 +21,12 @@
 
 rustPlatform.buildRustPackage {
   pname = "crosvm";
-  version = "0-unstable-2025-07-15";
+  version = "0-unstable-2025-07-24";
 
   src = fetchgit {
     url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "940eaae7246300bb01e1efb8c3d21ea93e0e63cd";
-    hash = "sha256-UD2/mGZ9eBxYcf7QR+SATooxxdo9dG9U4DSSF5u8s4Y=";
+    rev = "0865699a3bc381c058fabfed655ac54c9e4c58ec";
+    hash = "sha256-5diQzbo7mcUQmzjUOFNib2Vgqv/FehFL85ru0/AOe+Y=";
     fetchSubmodules = true;
   };
 
