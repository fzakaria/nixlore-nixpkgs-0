From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.zmod-simply-love: 5.8.1-april -> 5.8.1-march
Date: Sun, 10 May 2026 12:08:27 +0000
Message-ID: <518672.patch.8111c3308b97@nixpkgs.nixlore.dev>
In-Reply-To: <518672@nixpkgs.nixlore.dev>
References: <518672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518672/commits/8111c3308b971e61071d7f34de36522c411ba43f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix b/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix
index 3d57f82120fa..609351057803 100644
--- a/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix
+++ b/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zmod-simply-love";
-  version = "5.8.1-april";
+  version = "5.8.1-march";
 
   src = fetchFromGitHub {
     owner = "zarzob";
     repo = "Simply-Love-SM5";
     tag = finalAttrs.version;
-    hash = "sha256-4EkCR9M8xip2b8ddWyUIom2HM72Ba8KdVodIyc5h4p8=";
+    hash = "sha256-v5UP6qQMCdkc+mZkLyZDd+VUMtNmQg5CokzTm0vsBpM=";
   };
 
   postInstall = ''
