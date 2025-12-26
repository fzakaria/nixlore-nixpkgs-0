From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isabelle: remove jwiegley as maintainer
Date: Fri, 26 Dec 2025 01:45:23 +0000
Message-ID: <474227.patch.82fdfb5692c1@nixpkgs.nixlore.dev>
In-Reply-To: <474227@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227/commits/82fdfb5692c1b663f1b5e68fb0b6b5adcbdf83b0
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No activity for over three years now
---
 pkgs/by-name/is/isabelle/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 5099b41ca5ab..c0c9d040127a 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -277,7 +277,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.bsd3;
     maintainers = [
-      lib.maintainers.jwiegley
       lib.maintainers.jvanbruegge
     ];
     platforms = lib.platforms.unix;
