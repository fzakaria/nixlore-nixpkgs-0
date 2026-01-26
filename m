From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.libXdamage: 1.1.6 -> 1.1.7
Date: Mon, 26 Jan 2026 12:42:01 +0000
Message-ID: <483991.patch.b5d9f1f29bbf@nixpkgs.nixlore.dev>
In-Reply-To: <483991@nixpkgs.nixlore.dev>
References: <483991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483991/commits/b5d9f1f29bbf83e06e97f7dec7791d0e85c034dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxdamage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxdamage/package.nix b/pkgs/by-name/li/libxdamage/package.nix
index 39c34e3530fa..5f1ef0f064cb 100644
--- a/pkgs/by-name/li/libxdamage/package.nix
+++ b/pkgs/by-name/li/libxdamage/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxdamage";
-  version = "1.1.6";
+  version = "1.1.7";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libXdamage-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UnM8H1Ji/KNfZOfVBgxvzYGogLqOHmXJYhzwcnr7XRE=";
+    hash = "sha256-EnBn9SHT7kZ7l7yxRa66EHjiRU1EjodI65hNWzl73iQ=";
   };
 
   strictDeps = true;
