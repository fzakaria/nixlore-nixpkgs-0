From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcape: drop .meta.homepage
Date: Wed, 21 Oct 2026 05:06:19 +0000
Message-ID: <576690.patch.f843c45c4590@nixpkgs.nixlore.dev>
In-Reply-To: <576690@nixpkgs.nixlore.dev>
References: <576690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576690/commits/f843c45c4590f3304aab9d8459b11265e4b6fa54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's 404 and moreover that URL changed its owner
(that github username got deleted and reclaimed by someone else).

(cherry picked from commit 29412f45085155d9f5dc55345694ccdefccaf2bd)
---
 pkgs/by-name/xc/xcape/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcape/package.nix b/pkgs/by-name/xc/xcape/package.nix
index b13d3d4e7779..b25ff380949a 100644
--- a/pkgs/by-name/xc/xcape/package.nix
+++ b/pkgs/by-name/xc/xcape/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation {
       is to generate the Escape key when Left Control is pressed and
       released on its own.
     '';
-    homepage = "https://github.com/alols/xcape";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux;
