From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] havn: 0.3.10 -> 0.3.11
Date: Fri, 11 Dec 2026 04:51:28 +0000
Message-ID: <600624.patch.3989e65abffa@nixpkgs.nixlore.dev>
In-Reply-To: <600624@nixpkgs.nixlore.dev>
References: <600624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600624/commits/3989e65abffabdd9a1b0719305bd3637fb6d2bf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/havn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/havn/package.nix b/pkgs/by-name/ha/havn/package.nix
index 5efe47d23ec0..091638718df0 100644
--- a/pkgs/by-name/ha/havn/package.nix
+++ b/pkgs/by-name/ha/havn/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "havn";
-  version = "0.3.10";
+  version = "0.3.11";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mrjackwills";
     repo = "havn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CABTI2UilR4b0vQdWaiXJK8sRNVK1dV1d+2qckVcWSo=";
+    hash = "sha256-LOt1PsvzfD7nGIy/Ol+jr2zS2tOUzVJCd/UpvfX6esc=";
   };
 
-  cargoHash = "sha256-qw/+eN27SxPrg0ma3Lj04BDh/XWFPQk0f4hL5a9IzIE=";
+  cargoHash = "sha256-TmrL47Z4KYvq63FWGXNOspiKtmn2b3EwsBHsbeX3uqc=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
