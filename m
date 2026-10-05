From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] hawkthorne-journey: drop unused lua input
Date: Mon, 05 Oct 2026 05:56:53 +0000
Message-ID: <570393.patch.5fdc00d425ed@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/5fdc00d425ed99e0f012f91f9e9f0922a9a08ce6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hawkthorne-journey/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ha/hawkthorne-journey/package.nix b/pkgs/by-name/ha/hawkthorne-journey/package.nix
index 9d8ee57c9306..fe934c0c2d6e 100644
--- a/pkgs/by-name/ha/hawkthorne-journey/package.nix
+++ b/pkgs/by-name/ha/hawkthorne-journey/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   love,
-  lua,
   zip,
   makeWrapper,
   makeDesktopItem,
@@ -26,11 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     zip
     makeWrapper
     copyDesktopItems
-  ];
-
-  buildInputs = [
-    love
-    lua
     tmx2lua
   ];
 
