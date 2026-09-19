From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] yajl: fix homepage url
Date: Sat, 19 Sep 2026 11:56:41 +0000
Message-ID: <564898.patch.2fd281eabd4c@nixpkgs.nixlore.dev>
In-Reply-To: <564898@nixpkgs.nixlore.dev>
References: <564898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564898/commits/2fd281eabd4cf26d203c535513d45a57de013998
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub stopped redirecting GitHub Pages at github.com domain: https://github.blog/changelog/2021-01-29-github-pages-will-stop-redirecting-pages-sites-from-github-com-after-april-15-2021/
---
 pkgs/by-name/ya/yajl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yajl/package.nix b/pkgs/by-name/ya/yajl/package.nix
index f8f1a3dc0dd7..64db3c9a4796 100644
--- a/pkgs/by-name/ya/yajl/package.nix
+++ b/pkgs/by-name/ya/yajl/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       YAJL is a small event-driven (SAX-style) JSON parser written in ANSI
       C, and a small validating JSON generator.
     '';
-    homepage = "http://lloyd.github.com/yajl/";
+    homepage = "https://lloyd.github.io/yajl/";
     license = lib.licenses.isc;
     pkgConfigModules = [ "yajl" ];
     platforms = with lib.platforms; linux ++ darwin;
