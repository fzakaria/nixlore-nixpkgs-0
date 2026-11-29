From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-vpn-api-core: 6.1.1 -> 6.1.2
Date: Sun, 29 Nov 2026 11:27:48 +0000
Message-ID: <594990.patch.ca16a277aa24@nixpkgs.nixlore.dev>
In-Reply-To: <594990@nixpkgs.nixlore.dev>
References: <594990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594990/commits/ca16a277aa241df2d7cad084109e3add7f888955
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-api-core/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index 94e7a9bf3314..2fd9ac317a7b 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -35,19 +35,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "proton-vpn-api-core";
-  version = "6.1.1";
+  version = "6.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qM2S9tOh5NvrJJ9Unkr1DiLpNXPAN03OhIcxtO9rka0=";
+    hash = "sha256-E5dGsZYrcGu+kNVVVfsOHw+/1IXhIW3/9CfxFccFPms=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-5+bL1x9nSKyrpsGlHZ5PelpXbrNFvU04zY+g5FWZdc4=";
+    hash = "sha256-XdOve9UymexRiGMphSWNIXBT1ru+TCQBRvGkPLAKPvg=";
   };
 
   # https://github.com/ProtonVPN/python-proton-vpn-api-core/issues/44
