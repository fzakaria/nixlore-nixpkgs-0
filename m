From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupatch: enable tests on musl
Date: Fri, 20 Nov 2026 21:28:53 +0000
Message-ID: <591011.patch.1099f1293d23@nixpkgs.nixlore.dev>
In-Reply-To: <591011@nixpkgs.nixlore.dev>
References: <591011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591011/commits/1099f1293d23c9f0aa93a754f82ed6191d3c4a7b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They work now!
---
 pkgs/by-name/gn/gnupatch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnupatch/package.nix b/pkgs/by-name/gn/gnupatch/package.nix
index 391fdad8a700..35146f447ddd 100644
--- a/pkgs/by-name/gn/gnupatch/package.nix
+++ b/pkgs/by-name/gn/gnupatch/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     "ac_cv_func_strnlen_working=yes"
   ];
 
-  doCheck = stdenv.hostPlatform.libc != "musl";
+  doCheck = true;
 
   strictDeps = true;
 
