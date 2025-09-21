From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mountain-duck: 4.14.1.21330 -> 5.0.2.28022
Date: Sun, 21 Sep 2025 20:49:29 +0000
Message-ID: <445059.patch.39f654e69c59@nixpkgs.nixlore.dev>
In-Reply-To: <445059@nixpkgs.nixlore.dev>
References: <445059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445059/commits/39f654e69c595477fa863027ef0cc8dce68b0c3c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b458d093b14dacc3391bd450bd12795f19c58484)
---
 pkgs/by-name/mo/mountain-duck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mountain-duck/package.nix b/pkgs/by-name/mo/mountain-duck/package.nix
index c2ab2ae707ff..9af87b4c4ad3 100644
--- a/pkgs/by-name/mo/mountain-duck/package.nix
+++ b/pkgs/by-name/mo/mountain-duck/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mountain-duck";
-  version = "4.14.1.21330";
+  version = "5.0.2.28022";
 
   src = fetchurl {
     url = "https://dist.mountainduck.io/Mountain%20Duck-${finalAttrs.version}.zip";
-    sha256 = "0wcnqwzrhzgjpm7pqzbn4fbnwc5rnmw56gma0a1961d5j9vqcs49";
+    sha256 = "sha256-QismxRiDN6AfzaR8/WZq4O9Wj7knMXhGtIWjkhg/rAQ=";
   };
   dontUnpack = true;
 
