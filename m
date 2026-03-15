From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sointu: 0.5.0 -> 0.6.0
Date: Sun, 15 Mar 2026 09:18:22 +0000
Message-ID: <500025.patch.788da1838365@nixpkgs.nixlore.dev>
In-Reply-To: <500025@nixpkgs.nixlore.dev>
References: <500025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500025/commits/788da1838365e7cfe521b147cd74f5f9febb50e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sointu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
index 8d946ba21e88..8de094241e06 100644
--- a/pkgs/by-name/so/sointu/package.nix
+++ b/pkgs/by-name/so/sointu/package.nix
@@ -17,13 +17,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sointu";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "vsariola";
     repo = "sointu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xHKD+zArsdQVffwbbSOOdzC6o5sxpez8VLAwIzV5X4E=";
+    hash = "sha256-r/yNjod1yOT+CaOcyxhL0GuHK108CV2arVoqWE0kzco=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
   ];
 
   proxyVendor = true;
-  vendorHash = "sha256-gLDLKqu6k7/nwv6xHUE6MIYrbQFfVFAuUiMbLptcE5k=";
+  vendorHash = "sha256-GFLfUd8Y4TFfdej/zy3VkCUwme2S2uAP39TcfZEv1Bg=";
 
   subPackages = [
     "cmd/sointu-track"
