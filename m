From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pocket-id: re-enable a test, now it mocks networking
Date: Tue, 14 Jul 2026 10:08:37 +0000
Message-ID: <541751.patch.6fcfc6614bd5@nixpkgs.nixlore.dev>
In-Reply-To: <541751@nixpkgs.nixlore.dev>
References: <541751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541751/commits/6fcfc6614bd59e2956dab468eb0c510f8309a759
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a4e3d70fa5ac63357ccb732a660aa87e92d8fa3)
---
 pkgs/by-name/po/pocket-id/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 54e56b62f27c..5a034a1603bc 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -39,8 +39,6 @@ buildGo127Module (finalAttrs: {
 
   checkFlags = [
     "-tags=unit"
-    # requires networking
-    "-skip=TestOidcService_downloadAndSaveLogoFromURL"
   ];
 
   # required for TestIsURLPrivate
