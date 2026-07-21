From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16: 0.16.13 -> 0.16.14
Date: Tue, 21 Jul 2026 20:23:19 +0000
Message-ID: <544329.patch.28d4379b7c94@nixpkgs.nixlore.dev>
In-Reply-To: <544329@nixpkgs.nixlore.dev>
References: <544329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544329/commits/28d4379b7c942844183e2359fd6b2028b776bea6
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/stalwart/compare/v0.16.13...v0.16.14
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v0.16.14
---
 pkgs/by-name/st/stalwart_0_16/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index 5322b3046e72..7302046551fa 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -51,7 +51,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "0.16.13";
+  version = "0.16.14";
 
   __structuredAttrs = true;
 
@@ -59,10 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Uc1dUuu4TnpTKB17GArlo/hYT2gdUUnl3NxWalSB50k=";
+    hash = "sha256-FggCbIgn/7ncbuE02miIfwJh3Adaj0xcTTaOyYRHeQY=";
   };
 
-  cargoHash = "sha256-C+BwUqeYzutGcX13YgR1ngfUtuk+S12/k/xAYz68b3s=";
+  cargoHash = "sha256-pdwXJ5/Ko+UloTYHEkXOcyw5gVuHmyAAHDfWoTFZ8FY=";
 
   env = {
     # https://docs.rs/openssl/latest/openssl/#manual
