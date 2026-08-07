From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pocket-id: re-enable a test, now it mocks networking
Date: Fri, 07 Aug 2026 00:09:50 +0000
Message-ID: <550047.patch.7a4e3d70fa5a@nixpkgs.nixlore.dev>
In-Reply-To: <550047@nixpkgs.nixlore.dev>
References: <550047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550047/commits/7a4e3d70fa5ac63357ccb732a660aa87e92d8fa3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-id/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index b115ab8e8bdf..496f4c14539e 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -39,8 +39,6 @@ buildGo127Module (finalAttrs: {
 
   checkFlags = [
     "-tags=unit"
-    # requires networking
-    "-skip=TestOidcService_downloadAndSaveLogoFromURL"
   ];
 
   # required for TestIsURLPrivate
