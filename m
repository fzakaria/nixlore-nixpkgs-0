From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rayburst: 4.1.2 -> 4.1.3
Date: Sat, 28 Nov 2026 01:37:14 +0000
Message-ID: <594419.patch.16b21bb75407@nixpkgs.nixlore.dev>
In-Reply-To: <594419@nixpkgs.nixlore.dev>
References: <594419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594419/commits/16b21bb7540766a79e15376cc4b50d0d0d0cdde4
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AnInsomniacy/rayburst/releases/tag/v4.1.3
---
 pkgs/by-name/ra/rayburst/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index 717397a74e0a..671bd25f1bda 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -28,16 +28,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rayburst";
-  version = "4.1.2";
+  version = "4.1.3";
 
   src = fetchFromGitHub {
     owner = "AnInsomniacy";
     repo = "rayburst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bU1MQZM4oxt1iwUs/XwjeMjNNMm3VUKQyeVtMLFrZzo=";
+    hash = "sha256-Md0NOlT0cNcY0pToEaXVpHa/DdhcjbTwhYJB432Geyw=";
   };
 
-  cargoHash = "sha256-BeQV6B3ESNLjj3ZNnSl1UCHTly0zI6d2gJnwVRGsFpY=";
+  cargoHash = "sha256-NJnlI/Br4h/ch0+qU7Ei2xHUtxrKQt+Kq3CjaIfW7Nw=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
