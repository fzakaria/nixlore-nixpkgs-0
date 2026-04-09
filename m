From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-login: 0-unstable-2026-04-01 -> 0-unstable-2026-04-07
Date: Thu, 09 Apr 2026 23:53:01 +0000
Message-ID: <508470.patch.161fbe578f83@nixpkgs.nixlore.dev>
In-Reply-To: <508470@nixpkgs.nixlore.dev>
References: <508470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508470/commits/161fbe578f83977253e7a91c558fe5756147b7f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-login/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-login/package.nix b/pkgs/by-name/uu/uutils-login/package.nix
index 38165e913d12..783626f1b512 100644
--- a/pkgs/by-name/uu/uutils-login/package.nix
+++ b/pkgs/by-name/uu/uutils-login/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-login";
-  version = "0-unstable-2026-04-01";
+  version = "0-unstable-2026-04-07";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "login";
-    rev = "c1a70e6c2f8125076c69a7eed7b0c267731ef00e";
-    hash = "sha256-eW8edhGeE3XnPq59kl2tz78QEu8SBsUKGbjU8vYEOSs=";
+    rev = "20df30470f98dc50af80c23f53cd6cacc64e85c3";
+    hash = "sha256-YQsnKpJRG3rEllKb4KtPi+lUeGoywh/UGsMfvRBdu4M=";
   };
 
-  cargoHash = "sha256-h1judrTw9/r3iHRU3ndnJvx4ksHNCNHh67XpRDV1QkA=";
+  cargoHash = "sha256-dKpgyGcZEEx94iQH7NnO/X1+KLE/Bcdl1FFT7ijS1WE=";
 
   cargoBuildFlags = [ "--workspace" ];
 
