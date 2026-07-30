From: "Kanashimia" <chad@redpilled.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_15: disable automatic update by nixpkgs-update
Date: Thu, 30 Jul 2026 06:52:15 +0000
Message-ID: <547321.patch.8516a7e32730@nixpkgs.nixlore.dev>
In-Reply-To: <547321@nixpkgs.nixlore.dev>
References: <547321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547321/commits/8516a7e327302ecb279c576d8d4a9c492fc736b6
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

r-ryantm bot marks tries to update this package to 0.16, which is a false positive.
---
 pkgs/by-name/st/stalwart_0_15/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stalwart_0_15/package.nix b/pkgs/by-name/st/stalwart_0_15/package.nix
index 0fd63b04673c..f8ac41361727 100644
--- a/pkgs/by-name/st/stalwart_0_15/package.nix
+++ b/pkgs/by-name/st/stalwart_0_15/package.nix
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
   version = "0.15.5";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "stalwart";
