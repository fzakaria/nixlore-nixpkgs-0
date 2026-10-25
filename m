From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit-stdin-agent: 0.3.3 -> 0.3.4
Date: Sun, 25 Oct 2026 04:23:27 +0000
Message-ID: <578623.patch.6e2e0bbe3c3c@nixpkgs.nixlore.dev>
In-Reply-To: <578623@nixpkgs.nixlore.dev>
References: <578623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578623/commits/6e2e0bbe3c3ccefdfe35ca3b39f187fa1c32c518
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkit-stdin-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polkit-stdin-agent/package.nix b/pkgs/by-name/po/polkit-stdin-agent/package.nix
index 22acb033b0e5..4aefb608d8c6 100644
--- a/pkgs/by-name/po/polkit-stdin-agent/package.nix
+++ b/pkgs/by-name/po/polkit-stdin-agent/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polkit-stdin-agent";
-  version = "0.3.3";
+  version = "0.3.4";
 
   src = fetchFromCodeberg {
     owner = "r-vdp";
     repo = "polkit-stdin-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FXs8es49fpRBDz3//ryZtFKsROa7rcJJwRIeuS5zBwo=";
+    hash = "sha256-aZIKtIt/Z63o+81pW31iRmbVULx2ULz46UFfMaBQGVc=";
   };
 
-  cargoHash = "sha256-TbvJit+xbT7IIv7/uxXIKGjgEmVUwwdKfb4ptMQEztM=";
+  cargoHash = "sha256-Vbs5GwT9oPf0tm8PfyOs8TpEfeStxElWh7ftmvgodCo=";
 
   __structuredAttrs = true;
 
