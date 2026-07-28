From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpfr: Update license to LGPLv3+
Date: Tue, 28 Jul 2026 00:20:56 +0000
Message-ID: <546495.patch.e559ca8a28ea@nixpkgs.nixlore.dev>
In-Reply-To: <546495@nixpkgs.nixlore.dev>
References: <546495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546495/commits/e559ca8a28eab90f8b80d961b70d841bc9b309b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relicensed as LGPLv3+ since 3.0.0:
https://gitlab.inria.fr/mpfr/mpfr/-/commit/b64fdcf1c2c6d641121db314dff8c5c976b103de

(cherry picked from commit b56478586a3a0e7448485ad66b0a67ddf8777abb)
---
 pkgs/by-name/mp/mpfr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpfr/package.nix b/pkgs/by-name/mp/mpfr/package.nix
index 91199418e254..2b6068a9e2af 100644
--- a/pkgs/by-name/mp/mpfr/package.nix
+++ b/pkgs/by-name/mp/mpfr/package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
       floating-point arithmetic (53-bit mantissa).
     '';
 
-    license = lib.licenses.lgpl2Plus;
+    license = lib.licenses.lgpl3Plus;
 
     maintainers = [ ];
     platforms = lib.platforms.all;
