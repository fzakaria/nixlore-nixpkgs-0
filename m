From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uci: fix version
Date: Thu, 30 Jul 2026 19:51:24 +0000
Message-ID: <547512.patch.77c53ea2ba84@nixpkgs.nixlore.dev>
In-Reply-To: <547512@nixpkgs.nixlore.dev>
References: <547512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547512/commits/77c53ea2ba841188bcdff5dab31fe8d56170949f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://github.com/NixOS/nixpkgs/blob/770316de0cec4817ccd3cb373818e5b108054c1a/pkgs/README.md#versioning

Tracking: https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/uc/uci/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/uci/package.nix b/pkgs/by-name/uc/uci/package.nix
index 520351f5f9ab..3d76ac0a1248 100644
--- a/pkgs/by-name/uc/uci/package.nix
+++ b/pkgs/by-name/uc/uci/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "uci";
-  version = "unstable-2025-10-12";
+  version = "0-unstable-2025-10-12";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/uci.git";
