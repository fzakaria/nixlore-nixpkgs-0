From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tarpaulin: 0.37.5 -> 0.37.6
Date: Wed, 11 Nov 2026 17:34:28 +0000
Message-ID: <586819.patch.98e389d4f36f@nixpkgs.nixlore.dev>
In-Reply-To: <586819@nixpkgs.nixlore.dev>
References: <586819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586819/commits/98e389d4f36fced08105f34cd71fa8a3aacdbfa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tarpaulin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tarpaulin/package.nix b/pkgs/by-name/ca/cargo-tarpaulin/package.nix
index 827d8ca9caec..b4a615fc1540 100644
--- a/pkgs/by-name/ca/cargo-tarpaulin/package.nix
+++ b/pkgs/by-name/ca/cargo-tarpaulin/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-tarpaulin";
-  version = "0.37.5";
+  version = "0.37.6";
 
   src = fetchFromGitHub {
     owner = "xd009642";
     repo = "tarpaulin";
     tag = finalAttrs.version;
-    hash = "sha256-m3z4hBoktmFZTOhXmsQW9tsmbBGQwL1Pi9163tabjcY=";
+    hash = "sha256-Op4ilkhdGibjO0uxSV0t0XfdVTFg06Q+mQOUsCQ4eHI=";
   };
 
-  cargoHash = "sha256-3dbDxnPTjSsU242gSiEUhhLCRuqsHLFN0ZVJ7oKROeo=";
+  cargoHash = "sha256-B/S0ehM4Kwd+P68ZPP8ElFCElbG29J3nahPkestjzEY=";
 
   nativeBuildInputs = [
     pkg-config
