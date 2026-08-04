From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentype-sanitizer: 9.2.0 -> 9.3.0
Date: Tue, 04 Aug 2026 02:20:00 +0000
Message-ID: <549009.patch.ef1ea5cc0155@nixpkgs.nixlore.dev>
In-Reply-To: <549009@nixpkgs.nixlore.dev>
References: <549009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549009/commits/ef1ea5cc015505be6af33f9ef8feb884e148adf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentype-sanitizer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentype-sanitizer/package.nix b/pkgs/by-name/op/opentype-sanitizer/package.nix
index 1590d62f77d0..47ac81403d63 100644
--- a/pkgs/by-name/op/opentype-sanitizer/package.nix
+++ b/pkgs/by-name/op/opentype-sanitizer/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentype-sanitizer";
-  version = "9.2.0";
+  version = "9.3.0";
 
   src = fetchFromGitHub {
     owner = "khaledhosny";
     repo = "ots";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QRbF2GUDQsp8i6qVYlafSb9HaaozRuJ8dn1mhMMLeLc=";
+    hash = "sha256-dDhs1PWFhYwm8pzohX0rop0w9x8HVm6Ey4TqXqwL6HI=";
   };
 
   mesonFlags = [ "-Dcpp_std=c++17" ]; # required by gtest
