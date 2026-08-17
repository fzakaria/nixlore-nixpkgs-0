From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxvg: 0.0.6 -> 0.0.7
Date: Mon, 17 Aug 2026 02:48:09 +0000
Message-ID: <553505.patch.d6ab1aff3c58@nixpkgs.nixlore.dev>
In-Reply-To: <553505@nixpkgs.nixlore.dev>
References: <553505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553505/commits/d6ab1aff3c589522b1d87af2dda30eb4b4ee1695
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxvg/package.nix b/pkgs/by-name/ox/oxvg/package.nix
index c0fa0e79d9f8..d677f9508423 100644
--- a/pkgs/by-name/ox/oxvg/package.nix
+++ b/pkgs/by-name/ox/oxvg/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxvg";
-  version = "0.0.6";
+  version = "0.0.7";
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-0qi9rNHQHn01aq7rle84GVr2wlAPqb0Xobs0FjSBMh0=";
+    hash = "sha256-x2xK37GOQOu7tdOmxUxitdpDfEXzfrJveNnbjHCeuvs=";
   };
 
-  cargoHash = "sha256-WEh9/+vl0CtSuD622JSavAYmifYEeWAxCUxLtec9IWM=";
+  cargoHash = "sha256-NYMf4enipgr1dsiJMsSRpWHRi3BVDH92WRmYDOfmXVU=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
