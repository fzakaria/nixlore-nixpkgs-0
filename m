From: "lorev" <lorenzopasqui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lout: add l0r3v as maintainer
Date: Sun, 08 Nov 2026 00:19:20 +0000
Message-ID: <584767.patch.15b64f8b66f1@nixpkgs.nixlore.dev>
In-Reply-To: <584767@nixpkgs.nixlore.dev>
References: <584767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584767/commits/15b64f8b66f1653477ee3e9d63672fb1feb46545
X-GitHub-Login: l0r3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lout/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lout/package.nix b/pkgs/by-name/lo/lout/package.nix
index 609174be5e5b..f224955545d1 100644
--- a/pkgs/by-name/lo/lout/package.nix
+++ b/pkgs/by-name/lo/lout/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   ghostscript,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "lout";
   version = "3.43.4";
@@ -51,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
 
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ l0r3v ];
   };
 })
