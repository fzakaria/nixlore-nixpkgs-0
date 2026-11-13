From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gucharmap: 17.0.2 -> 18.0.0
Date: Fri, 13 Nov 2026 12:35:21 +0000
Message-ID: <587654.patch.66a3563d7583@nixpkgs.nixlore.dev>
In-Reply-To: <587654@nixpkgs.nixlore.dev>
References: <587654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587654/commits/66a3563d758321a12901a030e388e6b13db9cb9a
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gucharmap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/gucharmap/package.nix b/pkgs/by-name/gu/gucharmap/package.nix
index 17311a3989b3..776c955c358d 100644
--- a/pkgs/by-name/gu/gucharmap/package.nix
+++ b/pkgs/by-name/gu/gucharmap/package.nix
@@ -47,7 +47,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gucharmap";
-  version = "17.0.2";
+  version = "18.0.0";
 
   outputs = [
     "out"
@@ -60,8 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "gucharmap";
-    rev = finalAttrs.version;
-    hash = "sha256-LjXn8cFLqVZmLub0FRscyjg93u6g1EXsv3w0L4iiyqE=";
+    tag = finalAttrs.version;
+    hash = "sha256-rTqwzQVzjxWqFf92N/auk5ddilbl/wvG3Kn/eq7XPJ4=";
   };
 
   strictDeps = true;
