From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpfr: Update license to LGPLv3+
Date: Mon, 27 Jul 2026 19:14:18 +0000
Message-ID: <546394.patch.b56478586a3a@nixpkgs.nixlore.dev>
In-Reply-To: <546394@nixpkgs.nixlore.dev>
References: <546394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546394/commits/b56478586a3a0e7448485ad66b0a67ddf8777abb
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relicensed as LGPLv3+ since 3.0.0:
https://gitlab.inria.fr/mpfr/mpfr/-/commit/b64fdcf1c2c6d641121db314dff8c5c976b103de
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
