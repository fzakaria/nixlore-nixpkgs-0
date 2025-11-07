From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2024.1.1-unstable-2025-10-29 -> 2024.1.1-unstable-2025-11-06
Date: Fri, 07 Nov 2025 18:43:03 +0000
Message-ID: <459534.patch.ad624a924db3@nixpkgs.nixlore.dev>
In-Reply-To: <459534@nixpkgs.nixlore.dev>
References: <459534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459534/commits/ad624a924db33c66ea472c20403a94e6cd13c8a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 13e21edba534..3390f0d6d9d3 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2024.1.1-unstable-2025-10-29";
+  version = "2024.1.1-unstable-2025-11-06";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "766808196cf63ddf9ceb102fba193582daceb9de";
-    hash = "sha256-xS87LFAbnRg7uBbN7ARoGts3bNYkcpOm3xhojBepgIo=";
+    rev = "f7696e0b8515d53f0d0a7515cc27d3f80b3a5c28";
+    hash = "sha256-FhI6lem83STBWjFMlChy/hhletyBkVM3iUmJfAU91UE=";
   };
 
   aruco = callPackage ./aruco.nix { };
