From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cardwire: 0.12.2 -> 0.12.3
Date: Wed, 23 Sep 2026 23:37:29 +0000
Message-ID: <566357.patch.7c5db8723761@nixpkgs.nixlore.dev>
In-Reply-To: <566357@nixpkgs.nixlore.dev>
References: <566357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566357/commits/7c5db87237612382181a44919eacf0affd16ddd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardwire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
index b4b3d0058a2c..7c0ae255f676 100644
--- a/pkgs/by-name/ca/cardwire/package.nix
+++ b/pkgs/by-name/ca/cardwire/package.nix
@@ -22,7 +22,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cardwire";
-  version = "0.12.2";
+  version = "0.12.3";
 
   __structuredAttrs = true;
 
@@ -30,9 +30,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "opengamingcollective";
     repo = "cardwire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4f8owYjbvyZSChIOJW115EVIhmHFtZO6inCLzMQXGv4=";
+    hash = "sha256-nnalCEh0QdGigyd/BXWdomMnYBmR2BAKwYPuRtAEXVg=";
   };
-  cargoHash = "sha256-yhBsiAZrT9nk5RcqylSfj30kmdtWOer4XIUXuDe5Xl0=";
+  cargoHash = "sha256-IVA7FQyd5fSWbmremgZUfnRCPB0khtA+CWPFiePjJ04=";
 
   postPatch = ''
     # Workaround to build cardwire-ebpf, when RUSTC_BOOTSTRAP is set to 1
