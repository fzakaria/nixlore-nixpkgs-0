From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcape: drop .meta.homepage
Date: Wed, 21 Oct 2026 04:52:45 +0000
Message-ID: <576686.patch.29412f450851@nixpkgs.nixlore.dev>
In-Reply-To: <576686@nixpkgs.nixlore.dev>
References: <576686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576686/commits/29412f45085155d9f5dc55345694ccdefccaf2bd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's 404 and moreover that URL changed its owner
(that github username got deleted and reclaimed by someone else).
---
 pkgs/by-name/xc/xcape/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcape/package.nix b/pkgs/by-name/xc/xcape/package.nix
index 20ecf58592bd..66d2ea91cde0 100644
--- a/pkgs/by-name/xc/xcape/package.nix
+++ b/pkgs/by-name/xc/xcape/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation {
       is to generate the Escape key when Left Control is pressed and
       released on its own.
     '';
-    homepage = "https://github.com/alols/xcape";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux;
