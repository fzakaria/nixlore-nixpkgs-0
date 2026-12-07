From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tile38: 1.38.0 -> 1.39.0
Date: Mon, 07 Dec 2026 11:40:31 +0000
Message-ID: <598728.patch.acd1491f9b7e@nixpkgs.nixlore.dev>
In-Reply-To: <598728@nixpkgs.nixlore.dev>
References: <598728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598728/commits/acd1491f9b7ec0eec68575f1390931847fb590bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tile38/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tile38/package.nix b/pkgs/by-name/ti/tile38/package.nix
index 7d165e68a0bd..0617dd3b3713 100644
--- a/pkgs/by-name/ti/tile38/package.nix
+++ b/pkgs/by-name/ti/tile38/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tile38";
-  version = "1.38.0";
+  version = "1.39.0";
 
   src = fetchFromGitHub {
     owner = "tidwall";
     repo = "tile38";
     tag = finalAttrs.version;
-    hash = "sha256-jmUvsSOA16tGp1nAam8ae3cqHU6K2Lfiukfj16N3Hy0=";
+    hash = "sha256-DdhaepmlMbPMgXHrkd+dGxp7jLv27xqy1PnU1EeucTo=";
   };
 
-  vendorHash = "sha256-zSH5/AQFS73YJpy7kVxHXTF4kPuaxVl4aNdKUq1aqDM=";
+  vendorHash = "sha256-KRfRWkoIJQR8bgHCbmTgkTs+TpPNVG4Ea6QZ9kqbLzA=";
 
   subPackages = [
     "cmd/tile38-cli"
