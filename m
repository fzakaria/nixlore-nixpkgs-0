From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hawkthorne-journey: drop unused lua input
Date: Tue, 06 Oct 2026 08:00:08 +0000
Message-ID: <570799.patch.1b9a040aceb3@nixpkgs.nixlore.dev>
In-Reply-To: <570799@nixpkgs.nixlore.dev>
References: <570799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570799/commits/1b9a040aceb3f7eeb39ffff15a6bc32357ef23c3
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
 
