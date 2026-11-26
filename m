From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basex: 13.0 -> 13.1
Date: Thu, 26 Nov 2026 12:47:11 +0000
Message-ID: <593600.patch.74d514a29511@nixpkgs.nixlore.dev>
In-Reply-To: <593600@nixpkgs.nixlore.dev>
References: <593600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593600/commits/74d514a295117a561ab7f277b8392bec50f4a422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basex/package.nix b/pkgs/by-name/ba/basex/package.nix
index 4187486a7bec..7f89a23b3e3f 100644
--- a/pkgs/by-name/ba/basex/package.nix
+++ b/pkgs/by-name/ba/basex/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "basex";
-  version = "13.0";
+  version = "13.1";
 
   src = fetchurl {
     url = "http://files.basex.org/releases/${finalAttrs.version}/BaseX${
       builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version
     }.zip";
-    hash = "sha256-WUzF5MO7i25p2j/ru4w53nJREut/3/4JygNLdPyZTnI=";
+    hash = "sha256-D5nnqsuXjkRFJdSdN3isVbIkKb/hHDorF9qoJXYLaI4=";
   };
 
   nativeBuildInputs = [
