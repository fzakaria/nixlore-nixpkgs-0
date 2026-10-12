From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16: 0.16.25 -> 0.16.26
Date: Mon, 12 Oct 2026 22:38:56 +0000
Message-ID: <573409.patch.2af624e57790@nixpkgs.nixlore.dev>
In-Reply-To: <573409@nixpkgs.nixlore.dev>
References: <573409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573409/commits/2af624e57790c748fb26e29bb45ec942f323dadf
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* notable changes in this release include support for systemd notify
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v0.16.26
* diff: https://github.com/stalwartlabs/stalwart/compare/v0.16.25...v0.16.26

Related to: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4242675037
---
 pkgs/by-name/st/stalwart_0_16/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index 8762338145b9..bfb8c24ac2d1 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -51,7 +51,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "0.16.25";
+  version = "0.16.26";
 
   __structuredAttrs = true;
 
@@ -59,10 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cIghghMc9IpjFt2L6i36BMruqzabShDnDZWX9Bg0Nzs=";
+    hash = "sha256-CJ8XOWojIOD0/xBMDnZq0oS68vd77AEXkbT1nZx7bzY=";
   };
 
-  cargoHash = "sha256-QKgvkXfU7dpVkqYwUaJdVah+jHOHI8v2OnDTB627wXU=";
+  cargoHash = "sha256-fE4+Dq6SGDA6FVDPO1Zf/Ow2VUALRQlPxGk+iETxqts=";
 
   env = {
     # https://docs.rs/openssl/latest/openssl/#manual
