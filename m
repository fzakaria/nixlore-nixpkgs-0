From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-table-other: 5.1.7 -> 5.1.8
Date: Mon, 07 Sep 2026 02:09:23 +0000
Message-ID: <560742.patch.bd5d7f861c13@nixpkgs.nixlore.dev>
In-Reply-To: <560742@nixpkgs.nixlore.dev>
References: <560742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560742/commits/bd5d7f861c136d051d4427037912da62dbf1599e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-table-other/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-table-other/package.nix b/pkgs/by-name/fc/fcitx5-table-other/package.nix
index 427261053431..d7c81d049382 100644
--- a/pkgs/by-name/fc/fcitx5-table-other/package.nix
+++ b/pkgs/by-name/fc/fcitx5-table-other/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-table-other";
-  version = "5.1.7";
+  version = "5.1.8";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = pname;
     rev = version;
-    hash = "sha256-PoYDy0p/vflwVr5yCox2uSvr4ir6k2Yn1AQHmTw03Zk=";
+    hash = "sha256-WkofkNwT4qtcztspLXY/ysC03Y4PltoNpvvoYtuC2E4=";
   };
 
   nativeBuildInputs = [
