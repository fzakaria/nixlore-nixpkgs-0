From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.zmod-simply-love: 5.8.1-april -> 5.9.0-july-2
Date: Fri, 10 Jul 2026 18:21:27 +0000
Message-ID: <540468.patch.27f44c826e30@nixpkgs.nixlore.dev>
In-Reply-To: <540468@nixpkgs.nixlore.dev>
References: <540468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540468/commits/27f44c826e30b6dd1b1ced28457f5eb5b8d28566
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix b/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix
index c54f6d9cb8a6..912ab62186ea 100644
--- a/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix
+++ b/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zmod-simply-love";
-  version = "5.8.1-april";
+  version = "5.9.0-july-2";
 
   src = fetchFromGitHub {
     owner = "zarzob";
     repo = "Simply-Love-SM5";
     tag = finalAttrs.version;
-    hash = "sha256-4EkCR9M8xip2b8ddWyUIom2HM72Ba8KdVodIyc5h4p8=";
+    hash = "sha256-1sUiUPg5MzPZhdGdx3LqDbUIcSD+TkGKifj55S8MieQ=";
   };
 
   postInstall = ''
