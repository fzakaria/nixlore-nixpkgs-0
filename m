From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wepwolf: 1.2.0 -> 1.3.0
Date: Fri, 20 Nov 2026 09:17:20 +0000
Message-ID: <590776.patch.723682c30c31@nixpkgs.nixlore.dev>
In-Reply-To: <590776@nixpkgs.nixlore.dev>
References: <590776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590776/commits/723682c30c31f5dcb9eebe5086437eefa10a4536
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wepwolf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wepwolf/package.nix b/pkgs/by-name/we/wepwolf/package.nix
index fc79baab565d..3f6accc98582 100644
--- a/pkgs/by-name/we/wepwolf/package.nix
+++ b/pkgs/by-name/we/wepwolf/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wepwolf";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "StrongWind1";
     repo = "WEPWolf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZjhI9pmanBMkOIVHHLhC40sBqLyu24RAuBqLGjJDksM=";
+    hash = "sha256-/5gqJz491cUBiSgN86qi0GT2/zxW5c4Z//YNrh7V6A8=";
   };
 
-  cargoHash = "sha256-Rv8A5X644BgM0v/RwreHPTxZpQo+rvsny6vvO23cDRY=";
+  cargoHash = "sha256-FTcCKGTUBS5bWadWjUw/uk2xuZmPyOeg6lNYcv7mwIk=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
