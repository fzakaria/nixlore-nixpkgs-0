From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.evisum: 2.0.16 -> 2.0.19
Date: Wed, 02 Dec 2026 21:13:11 +0000
Message-ID: <596811.patch.42c064332888@nixpkgs.nixlore.dev>
In-Reply-To: <596811@nixpkgs.nixlore.dev>
References: <596811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596811/commits/42c064332888836d1e3b8c076ade0f17d6bb5c34
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/evisum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/evisum/default.nix b/pkgs/desktops/enlightenment/evisum/default.nix
index 34a8f7723ead..462c91da767f 100644
--- a/pkgs/desktops/enlightenment/evisum/default.nix
+++ b/pkgs/desktops/enlightenment/evisum/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evisum";
-  version = "2.0.16";
+  version = "2.0.19";
 
   src = fetchurl {
     url = "https://download.enlightenment.org/rel/apps/evisum/evisum-${finalAttrs.version}.tar.xz";
-    hash = "sha256-BPfQVlqAXaQJwkMe+P+8FLw94gxkmlD7gxU+plUYcU4=";
+    hash = "sha256-b8NIyOaXWYPfwjkPPrLRwGEZMDeisS38bfzdstwToLA=";
   };
 
   nativeBuildInputs = [
