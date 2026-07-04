From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gmic: 3.7.6 -> 4.0.8
Date: Sat, 04 Jul 2026 01:27:19 +0000
Message-ID: <538292.patch.971cc3d29e04@nixpkgs.nixlore.dev>
In-Reply-To: <538292@nixpkgs.nixlore.dev>
References: <538292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538292/commits/971cc3d29e0469dcd9639dcc41426776b439e4ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GreycLab/gmic/compare/v.3.7.6...v.4.0.8
---
 pkgs/by-name/gm/gmic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
index 77558ae90efd..979e87abfb84 100644
--- a/pkgs/by-name/gm/gmic/package.nix
+++ b/pkgs/by-name/gm/gmic/package.nix
@@ -31,7 +31,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gmic";
-  version = "3.7.6";
+  version = "4.0.8";
 
   outputs = [
     "out"
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GreycLab";
     repo = "gmic";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-hewDoraw6DCmj1EryZrODFDqzbKI2RhgRuXAop+pg7c=";
+    hash = "sha256-J7Hu8gui1WJFJy7R+fLdrFFHIOa+shSDpXzWFk4EDN0=";
   };
 
   # TODO: build this from source
