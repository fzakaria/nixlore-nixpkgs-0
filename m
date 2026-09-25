From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] mpfr: adopt
Date: Fri, 25 Sep 2026 18:06:21 +0000
Message-ID: <566920.patch.728a121ac598@nixpkgs.nixlore.dev>
In-Reply-To: <566920@nixpkgs.nixlore.dev>
References: <566920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566920/commits/728a121ac5984c7b1ab05e5e81d8b38fefbb22a0
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0374e8516dde15e25fb42e2b8a028462643e46cc)
---
 pkgs/by-name/mp/mpfr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpfr/package.nix b/pkgs/by-name/mp/mpfr/package.nix
index 2b6068a9e2af..35f0832e2f4a 100644
--- a/pkgs/by-name/mp/mpfr/package.nix
+++ b/pkgs/by-name/mp/mpfr/package.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
 
     license = lib.licenses.lgpl3Plus;
 
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ coolcuber ];
     platforms = lib.platforms.all;
   };
 }
