From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cups: add meta.changelog
Date: Thu, 10 Dec 2026 22:29:56 +0000
Message-ID: <600532.patch.3051fa93b1f7@nixpkgs.nixlore.dev>
In-Reply-To: <600532@nixpkgs.nixlore.dev>
References: <600532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600532/commits/3051fa93b1f7e40eb6058f997e1bd197aca14495
X-GitHub-Login: kafu-densha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210222956.G_MTg7N6h6M8fXEuoYaKMAEGabjZ7hLPYqKOXgD5_Rs@z>

(cherry picked from commit 65ec1abce5c2d14db8e011200b5f5f27417299c2)
---
 pkgs/by-name/cu/cups/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 2a39faf06a7e..d74ce4d0eeb7 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -188,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://openprinting.github.io/cups/";
     description = "Standards-based printing system for UNIX";
+    changelog = "https://github.com/OpenPrinting/cups/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
     platforms = lib.platforms.unix;
