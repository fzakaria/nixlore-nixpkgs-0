From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yara-x: 1.23.0 -> 1.24.0
Date: Thu, 26 Nov 2026 06:56:37 +0000
Message-ID: <593464.patch.2002b1b5de90@nixpkgs.nixlore.dev>
In-Reply-To: <593464@nixpkgs.nixlore.dev>
References: <593464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593464/commits/2002b1b5de90b0fed29ad75f5c5aa98ed2bd6847
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yara-x/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
index 3fdc5fb67fc0..ade13b04efa8 100644
--- a/pkgs/by-name/ya/yara-x/package.nix
+++ b/pkgs/by-name/ya/yara-x/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yara-x";
-  version = "1.23.0";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara-x";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wLgciyPaDeashJhnlpsKEDFN6H3GdZnTKNiiVLCfD4g=";
+    hash = "sha256-8x8iFb87iOzi+RM0/utCMNBAiGSlp2Cf3Tjt69R8QYU=";
   };
 
-  cargoHash = "sha256-MGFtimHxaGe6kJZWIKCD/gGo4gW0yw11zNn7GPL8i70=";
+  cargoHash = "sha256-t4K7/7bX5rtxclolOSPaWEfei7o7PoA6UPpaFWzlfiQ=";
 
   env = {
     CARGO_PROFILE_RELEASE_LTO = "fat";
