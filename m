From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scipopt-scip: drop unused cmakeFlags array.
Date: Fri, 22 Aug 2025 14:47:36 +0000
Message-ID: <435899.patch.78b77878bfaf@nixpkgs.nixlore.dev>
In-Reply-To: <435899@nixpkgs.nixlore.dev>
References: <435899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435899/commits/78b77878bfaf2e9fb62355c316841b5a5797ceea
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-scip/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
index 0a4c491ce1bb..ec54c7413e8b 100644
--- a/pkgs/by-name/sc/scipopt-scip/package.nix
+++ b/pkgs/by-name/sc/scipopt-scip/package.nix
@@ -51,8 +51,6 @@ stdenv.mkDerivation rec {
     mpfr # if not included, throws fatal error: mpfr.h not found
   ];
 
-  cmakeFlags = [ ];
-
   doCheck = true;
 
   meta = {
