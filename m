From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] clightning: remove unnecessary `autogen` dependency
Date: Fri, 20 Mar 2026 05:22:35 +0000
Message-ID: <501519.patch.168be1e50f49@nixpkgs.nixlore.dev>
In-Reply-To: <501519@nixpkgs.nixlore.dev>
References: <501519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501519/commits/168be1e50f49ffbf0e0ed497ca137e2590081c7c
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 2ad63012eca3..826d774dbbc5 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -5,7 +5,6 @@
   darwin,
   fetchurl,
   autoconf,
-  autogen,
   automake,
   gettext,
   libtool,
@@ -41,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
   # option to libtool, also we have to add the modified gsed package.
   nativeBuildInputs = [
     autoconf
-    autogen
     automake
     gettext
     libtool
