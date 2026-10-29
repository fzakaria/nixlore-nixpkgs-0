From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cracklib: 2.10.3 -> 2.10.4
Date: Thu, 29 Oct 2026 01:18:29 +0000
Message-ID: <580336.patch.1b27ab49711a@nixpkgs.nixlore.dev>
In-Reply-To: <580336@nixpkgs.nixlore.dev>
References: <580336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580336/commits/1b27ab49711a521cdec694910d2cb513a23e39c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cracklib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cracklib/package.nix b/pkgs/by-name/cr/cracklib/package.nix
index 9a1c37363f51..3b45146736df 100644
--- a/pkgs/by-name/cr/cracklib/package.nix
+++ b/pkgs/by-name/cr/cracklib/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cracklib";
-  version = "2.10.3";
+  version = "2.10.4";
 
   src = fetchFromGitHub {
     owner = "cracklib";
     repo = "cracklib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ORpJje4TGw1STtvRiNEwUwSDbLXdS+WgXGlc1Wtf/gw=";
+    hash = "sha256-d59/7LZfG9GvIYnqXEqInPnBn1x6calLEjwDkFbq96U=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
