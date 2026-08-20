From: "Patrick Walsh" <patrick.walsh@ironcorelabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdr: 0.8.0 -> 0.8.2
Date: Thu, 20 Aug 2026 23:20:19 +0000
Message-ID: <554861.patch.916377a8f81a@nixpkgs.nixlore.dev>
In-Reply-To: <554861@nixpkgs.nixlore.dev>
References: <554861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554861/commits/916377a8f81a1cf4834e110f8fbe2666938dbc4b
X-GitHub-Login: zmre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/herdr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index c61728d73780..b2ae8bae6a4c 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -12,7 +12,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr";
-  version = "0.8.0";
+  version = "0.8.2";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "herdrdev";
     repo = "herdr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-empFQ+hrnCh2JhOzQRWSCLV0YoZC3DXW3bY6k8YuJjk=";
+    hash = "sha256-sEGIN3dLZasaHob3EHscWBCIQHflMQVchYmzgsETDk4=";
   };
 
-  cargoHash = "sha256-E1lBgpTFZwNjeALeg/atwbDFL/XQbUnvCdX7ohbAHAc=";
+  cargoHash = "sha256-4VThqPwYYEsGvaOKjBeL6XAC5bnNWB6oUMWP/uXc/UQ=";
 
   zigDeps = zig_0_15.fetchDeps {
     inherit (finalAttrs) pname version;
