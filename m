From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] codon: fix license
Date: Fri, 13 Nov 2026 11:32:02 +0000
Message-ID: <587622.patch.5dbcf304d970@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/5dbcf304d970f16df58e52da3f4a7ce3abfe9a6d
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/compilers/codon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
index 491f38f2606a..253edaf33040 100644
--- a/pkgs/development/compilers/codon/default.nix
+++ b/pkgs/development/compilers/codon/default.nix
@@ -136,7 +136,7 @@ stdenv.mkDerivation {
     description = "High-performance, zero-overhead, extensible Python compiler using LLVM";
     homepage = "https://docs.exaloop.io/codon";
     maintainers = [ ];
-    license = lib.licenses.bsl11;
+    license = lib.licenses.asl20;
     platforms = lib.platforms.all;
     broken = true; # `codon-llvm` build fails on darwin and linux
   };
