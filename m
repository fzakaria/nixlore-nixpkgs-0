From: "areon546" <57325743+areon546@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jp2a: rename url
Date: Mon, 03 Nov 2025 16:56:11 +0000
Message-ID: <458155.patch.c36b0e74c1ea@nixpkgs.nixlore.dev>
In-Reply-To: <458155@nixpkgs.nixlore.dev>
References: <458155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458155/commits/c36b0e74c1ead92754e8fc91c628afec1d859f6e
X-GitHub-Login: areon546
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previous url would redirect users to a variety of websites, seems domain no longer maintained
doesn't make sense to have a link to a broken website, at least the github page directs users to
more active developers

original page that would have been hosted: https://github.com/cslarsen/csl.name/blob/master/source/jp2a/index.html
---
 pkgs/by-name/jp/jp2a/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jp/jp2a/package.nix b/pkgs/by-name/jp/jp2a/package.nix
index 10ff29d72b96..22e5fadc3b62 100644
--- a/pkgs/by-name/jp/jp2a/package.nix
+++ b/pkgs/by-name/jp/jp2a/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
-    homepage = "https://csl.name/jp2a/";
+    homepage = "https://github.com/Talinx/jp2a";
     description = "Small utility that converts JPG images to ASCII";
     license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.FlorianFranzen ];
