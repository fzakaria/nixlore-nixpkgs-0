From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-l2tp: 1.52.0 -> 1.52.6
Date: Thu, 23 Apr 2026 14:24:50 +0000
Message-ID: <512792.patch.abb471b06320@nixpkgs.nixlore.dev>
In-Reply-To: <512792@nixpkgs.nixlore.dev>
References: <512792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512792/commits/abb471b06320000521e7433f608c2c635e28b448
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-l2tp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-l2tp/package.nix b/pkgs/by-name/ne/networkmanager-l2tp/package.nix
index 54f2edb95488..31ab962044a0 100644
--- a/pkgs/by-name/ne/networkmanager-l2tp/package.nix
+++ b/pkgs/by-name/ne/networkmanager-l2tp/package.nix
@@ -23,13 +23,13 @@
 stdenv.mkDerivation rec {
   name = "${pname}${lib.optionalString withGnome "-gnome"}-${version}";
   pname = "NetworkManager-l2tp";
-  version = "1.52.0";
+  version = "1.52.6";
 
   src = fetchFromGitHub {
     owner = "nm-l2tp";
     repo = "NetworkManager-l2tp";
     rev = version;
-    hash = "sha256-5EIG/5fexhrcOOQE+31+TJKMtINGVL+EI32m9tEhYVo=";
+    hash = "sha256-ZU3pqEFA40JVfYc/cNhGK27ZXkI2BaL/LNqJBw+N0Ug=";
   };
 
   patches = [
