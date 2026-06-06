From: "Gabriel Soldani" <gabriel@gabrielsoldani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-vpn (darwin): 6.4.0 -> 6.5.0
Date: Sat, 06 Jun 2026 21:10:46 +0000
Message-ID: <528944.patch.a322b0e7aee9@nixpkgs.nixlore.dev>
In-Reply-To: <528944@nixpkgs.nixlore.dev>
References: <528944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528944/commits/a322b0e7aee99de7f8efd9dac724936ce0f4d25c
X-GitHub-Login: gabrielsoldani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-vpn/darwin.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn/darwin.nix b/pkgs/by-name/pr/proton-vpn/darwin.nix
index 14df551ac737..b5985c5e7ae4 100644
--- a/pkgs/by-name/pr/proton-vpn/darwin.nix
+++ b/pkgs/by-name/pr/proton-vpn/darwin.nix
@@ -8,13 +8,16 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-vpn";
-  version = "6.4.0";
+  version = "6.5.0";
 
   src = fetchurl {
     url = "https://github.com/ProtonVPN/ios-mac-app/releases/download/mac%2F${finalAttrs.version}/ProtonVPN_mac_v${finalAttrs.version}.dmg";
-    hash = "sha256-F5NS7NNqxNJcl7gFaqWtWxBxBbV6Btp7cyyDpegEGLQ=";
+    hash = "sha256-lB44pIA5AxdcYQ/iccWcqJDOrQkVLRVl0vy1HuPPl8o=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   sourceRoot = ".";
 
   nativeBuildInputs = [ _7zz ];
