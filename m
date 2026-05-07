From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newflasher: 59 -> 60
Date: Thu, 07 May 2026 02:57:13 +0000
Message-ID: <517514.patch.0a04f29ef68a@nixpkgs.nixlore.dev>
In-Reply-To: <517514@nixpkgs.nixlore.dev>
References: <517514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517514/commits/0a04f29ef68a2ce1284f07a159b0098ecc7ab6b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newflasher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/newflasher/package.nix b/pkgs/by-name/ne/newflasher/package.nix
index e0d50484180b..ad7e0ab81095 100644
--- a/pkgs/by-name/ne/newflasher/package.nix
+++ b/pkgs/by-name/ne/newflasher/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newflasher";
-  version = "59";
+  version = "60";
 
   src = fetchFromGitHub {
     owner = "munjeni";
     repo = "newflasher";
     tag = "${finalAttrs.version}";
-    hash = "sha256-ulcHbSoMXnu0pauYUaZiTVvl5VtEYnYy3ljtZ0oEvGM=";
+    hash = "sha256-YmFY0WPT92f5zN10TEfuRv2mzhEweqeZEpzWCK4otYg=";
   };
 
   buildInputs = [
