From: "Chahatpreet Singh" <c@chahat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armadillo: 15.2.3 -> 15.4.1
Date: Mon, 13 Jul 2026 00:35:42 +0000
Message-ID: <541258.patch.9f15ca6df1b6@nixpkgs.nixlore.dev>
In-Reply-To: <541258@nixpkgs.nixlore.dev>
References: <541258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541258/commits/9f15ca6df1b6d752e0cf75dff9e4731c92fce3bc
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armadillo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/armadillo/package.nix b/pkgs/by-name/ar/armadillo/package.nix
index ddf1ded228c4..7c1206d274d3 100644
--- a/pkgs/by-name/ar/armadillo/package.nix
+++ b/pkgs/by-name/ar/armadillo/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "armadillo";
-  version = "15.2.3";
+  version = "15.4.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/arma/armadillo-${finalAttrs.version}.tar.xz";
-    hash = "sha256-AYLWfWlJ5DR6C8YvyMJ5O+frIDxx8Z7f+T+MRf1KgZA=";
+    hash = "sha256-EngbrzPHG2IsLwQP0nFDR50SDsidQPiJYh8LG7YjLic=";
   };
 
   nativeBuildInputs = [ cmake ];
