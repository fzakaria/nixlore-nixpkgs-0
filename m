From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keystore-explorer: 5.6.0 -> 5.6.1
Date: Sat, 03 Jan 2026 19:57:12 +0000
Message-ID: <476682.patch.acd5bc33822c@nixpkgs.nixlore.dev>
In-Reply-To: <476682@nixpkgs.nixlore.dev>
References: <476682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476682/commits/acd5bc33822cccdc43f46616a3ab5d855ede4a4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keystore-explorer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keystore-explorer/package.nix b/pkgs/by-name/ke/keystore-explorer/package.nix
index 6739ab2d1b0e..646028c204ac 100644
--- a/pkgs/by-name/ke/keystore-explorer/package.nix
+++ b/pkgs/by-name/ke/keystore-explorer/package.nix
@@ -11,13 +11,13 @@ let
   jdk = jdk11;
 in
 stdenv.mkDerivation rec {
-  version = "5.6.0";
+  version = "5.6.1";
   pname = "keystore-explorer";
   src = fetchzip {
     url = "https://github.com/kaikramer/keystore-explorer/releases/download/v${version}/kse-${
       lib.replaceStrings [ "." ] [ "" ] version
     }.zip";
-    sha256 = "sha256-+ZgALJaZodLmAtdCIE1SG6D0lzlETg4mMPXheXmGhPc=";
+    sha256 = "sha256-yhYQpeBoicILYEXpW+oqDdF+KieDbNmTFpxL+aA8vTw=";
   };
 
   # glib is necessary so file dialogs don't hang.
