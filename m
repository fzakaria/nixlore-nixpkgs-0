From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] yara-x: 1.24.0 -> 1.25.0
Date: Sun, 06 Dec 2026 17:29:16 +0000
Message-ID: <598381.patch.a3a484a308b3@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/a3a484a308b328f63980776ee5aadec131f105f4
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yara-x/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
index ade13b04efa8..741908657fce 100644
--- a/pkgs/by-name/ya/yara-x/package.nix
+++ b/pkgs/by-name/ya/yara-x/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yara-x";
-  version = "1.24.0";
+  version = "1.25.0";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara-x";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8x8iFb87iOzi+RM0/utCMNBAiGSlp2Cf3Tjt69R8QYU=";
+    hash = "sha256-ZznwAyL5OJUAzHSkBs0bd/PxBWxSlcUS2s5XRJrMrVY=";
   };
 
-  cargoHash = "sha256-t4K7/7bX5rtxclolOSPaWEfei7o7PoA6UPpaFWzlfiQ=";
+  cargoHash = "sha256-KkB2Z6i33iv043f9Qi8Iwv+OmY4m1fyKqlJ1DGvNffM=";
 
   env = {
     CARGO_PROFILE_RELEASE_LTO = "fat";
