From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16: 0.16.23 -> 0.16.25
Date: Tue, 06 Oct 2026 00:23:28 +0000
Message-ID: <570678.patch.94cfca184fe5@nixpkgs.nixlore.dev>
In-Reply-To: <570678@nixpkgs.nixlore.dev>
References: <570678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570678/commits/94cfca184fe57423491ebd15faec683c5a861abf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart_0_16/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index 6d9ad308b841..4d4018cf561f 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -51,7 +51,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "0.16.23";
+  version = "0.16.25";
 
   __structuredAttrs = true;
 
@@ -59,10 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L6Z1MU/WSC5pOFbTi1hGOjlj5P93uAOHoo0lBOPFqSI=";
+    hash = "sha256-cIghghMc9IpjFt2L6i36BMruqzabShDnDZWX9Bg0Nzs=";
   };
 
-  cargoHash = "sha256-c0egLrYBiq+28Roqeq1L9QShtSHz+zJ3zisrm+Ekjdk=";
+  cargoHash = "sha256-QKgvkXfU7dpVkqYwUaJdVah+jHOHI8v2OnDTB627wXU=";
 
   env = {
     # https://docs.rs/openssl/latest/openssl/#manual
