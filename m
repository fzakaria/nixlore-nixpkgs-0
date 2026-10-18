From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyalsa: 2.0.0-unstable-2026-09-29 -> 2.0.0-unstable-2026-10-14
Date: Sun, 18 Oct 2026 01:34:54 +0000
Message-ID: <575460.patch.6b11da1cb2a2@nixpkgs.nixlore.dev>
In-Reply-To: <575460@nixpkgs.nixlore.dev>
References: <575460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575460/commits/6b11da1cb2a2cfd18ca0bcfa11f144119fd730c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyalsa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinyalsa/package.nix b/pkgs/by-name/ti/tinyalsa/package.nix
index dd3fde0dd6a7..fc4a2c64aa37 100644
--- a/pkgs/by-name/ti/tinyalsa/package.nix
+++ b/pkgs/by-name/ti/tinyalsa/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyalsa";
-  version = "2.0.0-unstable-2026-09-29";
+  version = "2.0.0-unstable-2026-10-14";
 
   src = fetchFromGitHub {
     owner = "tinyalsa";
     repo = "tinyalsa";
-    rev = "961babfe962e71d952ae734074cc89576b28a9e7";
-    hash = "sha256-esuw40BFAKjYhLigflTWQoixcZkQ0e/Mc1UO/pNE05E=";
+    rev = "bbdba1e208f402c5b7d5cb3d42307a3db9f6bb1c";
+    hash = "sha256-WREUx5QCNsY0ovuwVDrJzuNWQFYzKP6n7+QTTiGlLLY=";
   };
 
   separateDebugInfo = true;
