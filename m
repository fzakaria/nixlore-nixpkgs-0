From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cracklib: 2.10.4 -> 2.10.4-gpg
Date: Wed, 02 Dec 2026 06:13:27 +0000
Message-ID: <596443.patch.473cc53e842f@nixpkgs.nixlore.dev>
In-Reply-To: <596443@nixpkgs.nixlore.dev>
References: <596443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596443/commits/473cc53e842f250e74ccc9b2a125b22cb2dd8719
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cracklib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cracklib/package.nix b/pkgs/by-name/cr/cracklib/package.nix
index f9f7e602bf7b..231be534942e 100644
--- a/pkgs/by-name/cr/cracklib/package.nix
+++ b/pkgs/by-name/cr/cracklib/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cracklib";
-  version = "2.10.4";
+  version = "2.10.4-gpg";
 
   src = fetchFromGitHub {
     owner = "cracklib";
     repo = "cracklib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d59/7LZfG9GvIYnqXEqInPnBn1x6calLEjwDkFbq96U=";
+    hash = "sha256-WGyO4X9Yj32MS0jGtASFfaMsMXeDAOPlER51wnmz61k=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
