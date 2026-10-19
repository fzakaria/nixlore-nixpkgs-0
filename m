From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] criterion: 2.4.3 -> 2.5.0
Date: Mon, 19 Oct 2026 12:36:25 +0000
Message-ID: <575983.patch.5f041437546a@nixpkgs.nixlore.dev>
In-Reply-To: <575983@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983/commits/5f041437546a964a0db3692ccdf4b098d0f894fe
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/criterion/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
index e730cc4e6dc3..ed417829b312 100644
--- a/pkgs/by-name/cr/criterion/package.nix
+++ b/pkgs/by-name/cr/criterion/package.nix
@@ -33,20 +33,19 @@ let
   klib = fetchFromGitHub {
     owner = "attractivechaos";
     repo = "klib";
-    rev = "cdb7e9236dc47abf8da7ebd702cc6f7f21f0c502";
-    hash = "sha256-+GaI5nXz4jYI0rO17xDhNtFpLlGL2WzeSVLMfB6Cl6E=";
+    rev = "97a0fcb790b43b9e5da8994f4671021fec036f19";
+    hash = "sha256-YSN+Vo7Mzf55R2PodDgIwIzkt4BDUVdlet3Xtc21rDI=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "criterion";
-  version = "2.4.3";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "Snaipe";
     repo = "Criterion";
     tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-X4m/uCyanS7HLtf6GyK4XuaT5i+HQt1PZC7gd813IVQ=";
+    hash = "sha256-vJ2b1bvwcdDgU23DrDfv73sg7nzrF7gF64gi6/4a1VQ=";
   };
 
   nativeBuildInputs = [
