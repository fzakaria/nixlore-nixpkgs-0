From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bison: drom unused `glrSupport` passthru
Date: Thu, 13 Nov 2025 21:19:34 +0000
Message-ID: <461373.patch.49a54f5e3717@nixpkgs.nixlore.dev>
In-Reply-To: <461373@nixpkgs.nixlore.dev>
References: <461373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461373/commits/49a54f5e3717dfac2c6c60c92285c42ff29e9a32
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs` never used that field and does not use it today. Let's drop it.
---
 pkgs/by-name/bi/bison/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/bi/bison/package.nix b/pkgs/by-name/bi/bison/package.nix
index 6b5fbd750de3..f52f48ce51a3 100644
--- a/pkgs/by-name/bi/bison/package.nix
+++ b/pkgs/by-name/bi/bison/package.nix
@@ -69,8 +69,4 @@ stdenv.mkDerivation rec {
 
     platforms = lib.platforms.unix;
   };
-
-  passthru = {
-    glrSupport = true;
-  };
 }
