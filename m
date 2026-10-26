From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16: 0.16.26 -> 0.16.27
Date: Mon, 26 Oct 2026 17:56:06 +0000
Message-ID: <579320.patch.5495f61742fe@nixpkgs.nixlore.dev>
In-Reply-To: <579320@nixpkgs.nixlore.dev>
References: <579320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579320/commits/5495f61742febadc2a260dc31ff5a46aaa3a7720
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

likely the last release from upstream for `stalwart_0_16`. If you have
a live instance, you will need to upgrade to this version prior to
migrating data with `stalwart-migrate` [1]

* diff: https://github.com/stalwartlabs/stalwart/compare/v0.16.26...v0.16.27
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v0.16.27

[1] https://stalw.art/docs/migration/#upgrading-a-stalwart-016-deployment
---
 pkgs/by-name/st/stalwart_0_16/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index bfb8c24ac2d1..fbfa7010bd7e 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -51,7 +51,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "0.16.26";
+  version = "0.16.27";
 
   __structuredAttrs = true;
 
@@ -59,10 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CJ8XOWojIOD0/xBMDnZq0oS68vd77AEXkbT1nZx7bzY=";
+    hash = "sha256-QaPhmiHFIFTdOai0+dfIZaXCctphYTm2h9lB2gcye5c=";
   };
 
-  cargoHash = "sha256-fE4+Dq6SGDA6FVDPO1Zf/Ow2VUALRQlPxGk+iETxqts=";
+  cargoHash = "sha256-imB0ItaQdHCJ5beJ0NOkl/8LdTF1Ocf6YPqSbjsn+Ps=";
 
   env = {
     # https://docs.rs/openssl/latest/openssl/#manual
