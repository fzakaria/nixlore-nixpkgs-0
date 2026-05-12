From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxinput: 1.0.0 -> 2.0.1
Date: Tue, 12 May 2026 16:55:22 +0000
Message-ID: <519489.patch.c2d9f1f0f9a1@nixpkgs.nixlore.dev>
In-Reply-To: <519489@nixpkgs.nixlore.dev>
References: <519489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519489/commits/c2d9f1f0f9a175961d77fd030ffc006bca91c045
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voxinput/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
index c8c74a36c71c..2f8173d07201 100644
--- a/pkgs/by-name/vo/voxinput/package.nix
+++ b/pkgs/by-name/vo/voxinput/package.nix
@@ -22,16 +22,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "voxinput";
-  version = "1.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "richiejp";
     repo = "VoxInput";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zb3tz8YuS2VJWXbr8+yBuL89vlDXadFowSzWuZ5a0WI=";
+    hash = "sha256-+oHyWmKApbAL9Jfo/WCJUcIb7lmrHj1hSuw2KkKtaN0=";
   };
 
-  vendorHash = "sha256-NMuHvhN1A6TQ18Z1H8k8Sy7Py9744Xv95MZz0QvExQY=";
+  vendorHash = "sha256-f6eVtsxwsTmdxxgjsWWQXCfAsFO6OUDWUNPraxZfsb4=";
 
   nativeBuildInputs = [
     makeWrapper
