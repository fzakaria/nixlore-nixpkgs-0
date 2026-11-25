From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] fontconfig: add meta.changelog
Date: Wed, 25 Nov 2026 06:29:54 +0000
Message-ID: <592855.patch.ed7da539530a@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855/commits/ed7da539530a35c9801577a354c0b25166cc9573
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77c49d0b1a23a376d2df820d7bb6162f55166552)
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
