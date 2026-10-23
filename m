From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lincity: use libpng instead of libpng12
Date: Fri, 23 Oct 2026 09:27:52 +0000
Message-ID: <577728.patch.e55768d5ee32@nixpkgs.nixlore.dev>
In-Reply-To: <577728@nixpkgs.nixlore.dev>
References: <577728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577728/commits/e55768d5ee3266b514fee8b87cb9e4d68bae1172
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lincity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
index bb3cd8da3b08..5a23f414b906 100644
--- a/pkgs/by-name/li/lincity/package.nix
+++ b/pkgs/by-name/li/lincity/package.nix
@@ -9,7 +9,7 @@
   xorgproto,
   libice,
   libsm,
-  libpng12,
+  libpng,
   zlib,
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libice
-    libpng12
+    libpng
     libsm
     libx11
     libxext
