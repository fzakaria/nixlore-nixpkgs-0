From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifont: 18.0.01 -> 18.0.02
Date: Thu, 03 Dec 2026 06:51:23 +0000
Message-ID: <596928.patch.bab8e29290fb@nixpkgs.nixlore.dev>
In-Reply-To: <596928@nixpkgs.nixlore.dev>
References: <596928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596928/commits/bab8e29290fb73c8df1a900880758d4dff243598
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifont/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
index faed213b6efd..d4207493217b 100644
--- a/pkgs/by-name/un/unifont/package.nix
+++ b/pkgs/by-name/un/unifont/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "unifont";
-  version = "18.0.01";
+  version = "18.0.02";
 
   strictDeps = true;
 
   src = fetchurl {
     url = "mirror://gnu/unifont/unifont-${finalAttrs.version}/unifont-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6rYIR6rDTIdodlzsx4Ifr1DeJjYYe0Urm1+lChKwC8M=";
+    hash = "sha256-o28ADW9GWICihcC5qkW8vtZvuaIX6dWT78gei3Bm+Mc=";
   };
 
   postPatch = ''
