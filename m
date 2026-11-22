From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fontconfig: add meta.changelog
Date: Sun, 22 Nov 2026 09:53:56 +0000
Message-ID: <591676.patch.77c49d0b1a23@nixpkgs.nixlore.dev>
In-Reply-To: <591676@nixpkgs.nixlore.dev>
References: <591676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591676/commits/77c49d0b1a23a376d2df820d7bb6162f55166552
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index ae32a011d4cb..87253b9a5004 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -120,6 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://gitlab.freedesktop.org/fontconfig/fontconfig/-/releases/${finalAttrs.version}";
     description = "Library for font customization and configuration";
     homepage = "http://fontconfig.org/";
     license = lib.licenses.bsd2; # custom but very bsd-like
