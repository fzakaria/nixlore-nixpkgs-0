From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yeswiki: 4.6.7 -> 4.7.2
Date: Wed, 30 Sep 2026 16:07:18 +0000
Message-ID: <568720.patch.11dcc0b22ff7@nixpkgs.nixlore.dev>
In-Reply-To: <568720@nixpkgs.nixlore.dev>
References: <568720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568720/commits/11dcc0b22ff71697b4669f4e9dbb9c4bbf92ebb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yeswiki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index f79583e0a8df..527f56e4c9b5 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -4,7 +4,7 @@
   unzip,
 }:
 let
-  version = "4.6.7";
+  version = "4.7.2";
 in
 stdenv.mkDerivation {
   pname = "yeswiki";
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
   # The release archive contains the bundled PHP and JavaScript dependencies.
   src = fetchurl {
     url = "https://github.com/YesWiki/yeswiki/releases/download/v${version}/yeswiki-v${version}.zip";
-    hash = "sha256-QgF08amdCh4q3E3/wat4e/KhIWMtBTkFJzT3p5m61FU=";
+    hash = "sha256-NItzFdkznFcm8PM9rHdTrL9dsOG3ahcjxVqz/P7kax0=";
   };
 
   nativeBuildInputs = [
