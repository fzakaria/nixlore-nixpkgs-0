From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-vpn-api-core: 6.2.0 -> 6.3.0
Date: Wed, 09 Dec 2026 05:34:44 +0000
Message-ID: <599699.patch.1a67d37e5f26@nixpkgs.nixlore.dev>
In-Reply-To: <599699@nixpkgs.nixlore.dev>
References: <599699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599699/commits/1a67d37e5f260fd7fe91fc358dfadbfd78ec6d92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-api-core/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index 5c38f9de1e32..06848bd59122 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -35,19 +35,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "proton-vpn-api-core";
-  version = "6.2.0";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HxzDc6qw4/J4or5E1/nFwMlEy/gq+PkFLEzPR01OWHM=";
+    hash = "sha256-26m09Z6TfF24oqE9nbQG8ZX3wIUN4YUOtMegty7x2vU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-5h+3HNrPXJPLz674nscObGFdChcMlkamVwdav8WMGvw=";
+    hash = "sha256-dn59sbkSuIQJd6+jiqLDPSKENWl9NidHxisXRkIYrZs=";
   };
 
   # https://github.com/ProtonVPN/python-proton-vpn-api-core/issues/44
