From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengamepadui: 0.46.1 -> 0.47.0
Date: Tue, 17 Nov 2026 12:07:00 +0000
Message-ID: <589487.patch.88f908741d57@nixpkgs.nixlore.dev>
In-Reply-To: <589487@nixpkgs.nixlore.dev>
References: <589487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589487/commits/88f908741d577a49c04628a4088f602a51577d74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengamepadui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
index 8a4ee5c33f0f..dabb6b739118 100644
--- a/pkgs/by-name/op/opengamepadui/package.nix
+++ b/pkgs/by-name/op/opengamepadui/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opengamepadui";
-  version = "0.46.1";
+  version = "0.47.0";
 
   buildType = if withDebug then "debug" else "release";
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ShadowBlip";
     repo = "OpenGamepadUI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7/K98YGMw8heRu//+vYKXo156FvPRULbMiitkhCdw2I=";
+    hash = "sha256-GpSkOq0WpBhOYMDLmRglNVKp7ucDGNhuiax9kq9IRaY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
