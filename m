From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.proton-vpn-api-core: 6.1.2 -> 6.2.0
Date: Mon, 30 Nov 2026 11:34:38 +0000
Message-ID: <595520.patch.298fa9725907@nixpkgs.nixlore.dev>
In-Reply-To: <595520@nixpkgs.nixlore.dev>
References: <595520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595520/commits/298fa9725907dd61e4bb24d961c58cb73a1dd31d
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-api-core/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index 2fd9ac317a7b..816b71b32e89 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -35,19 +35,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "proton-vpn-api-core";
-  version = "6.1.2";
+  version = "6.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E5dGsZYrcGu+kNVVVfsOHw+/1IXhIW3/9CfxFccFPms=";
+    hash = "sha256-HxzDc6qw4/J4or5E1/nFwMlEy/gq+PkFLEzPR01OWHM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-XdOve9UymexRiGMphSWNIXBT1ru+TCQBRvGkPLAKPvg=";
+    hash = "sha256-5h+3HNrPXJPLz674nscObGFdChcMlkamVwdav8WMGvw=";
   };
 
   # https://github.com/ProtonVPN/python-proton-vpn-api-core/issues/44
