From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xhtml1: set license
Date: Wed, 06 May 2026 09:12:01 +0000
Message-ID: <517233.patch.c19401508b97@nixpkgs.nixlore.dev>
In-Reply-To: <517233@nixpkgs.nixlore.dev>
References: <517233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517233/commits/c19401508b97df2c57c03d51fea33d39851c67ab
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://www.w3.org/Consortium/Legal/copyright-software-19980720.html
---
 pkgs/by-name/xh/xhtml1/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xh/xhtml1/package.nix b/pkgs/by-name/xh/xhtml1/package.nix
index 4d13bd1624dc..020abcab5419 100644
--- a/pkgs/by-name/xh/xhtml1/package.nix
+++ b/pkgs/by-name/xh/xhtml1/package.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation {
     homepage = "https://www.w3.org/TR/xhtml1/";
     description = "DTDs for XHTML 1.0, the Extensible HyperText Markup Language";
     platforms = lib.platforms.unix;
+    license = lib.licenses.w3c-19980720;
   };
 }
