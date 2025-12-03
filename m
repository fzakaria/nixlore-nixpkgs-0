From: "Matthew Croughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/tr/tracker/package.nix
Date: Wed, 03 Dec 2025 22:03:13 +0000
Message-ID: <467625.patch.86d1398a0537@nixpkgs.nixlore.dev>
In-Reply-To: <467625@nixpkgs.nixlore.dev>
References: <467625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467625/commits/86d1398a0537011e5449920a04f4c5720c60b499
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/tr/tracker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tracker/package.nix b/pkgs/by-name/tr/tracker/package.nix
index f69fccc390ed..2c89fe3352a4 100644
--- a/pkgs/by-name/tr/tracker/package.nix
+++ b/pkgs/by-name/tr/tracker/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-iSbs/q2xi9+tw3twuJpZ8Xky2N4ss5bqMSq1Dx0eCT8=";
 
   meta = {
-    description = "A terminal-based real-time satellite tracking and orbit prediction application";
+    description = "Terminal-based real-time satellite tracking and orbit prediction application";
     homepage = "https://github.com/ShenMian/tracker";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ matthewcroughan ];
