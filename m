From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libplist: 2.7.0 -> 2.8.1
Date: Wed, 30 Sep 2026 01:43:40 +0000
Message-ID: <568453.patch.bd8e634bb31d@nixpkgs.nixlore.dev>
In-Reply-To: <568453@nixpkgs.nixlore.dev>
References: <568453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568453/commits/bd8e634bb31ddf45172b4d7fb8b7abd241868bc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libplist/package.nix b/pkgs/by-name/li/libplist/package.nix
index 66a78b3d711c..3ae90db3f678 100644
--- a/pkgs/by-name/li/libplist/package.nix
+++ b/pkgs/by-name/li/libplist/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libplist";
-  version = "2.7.0";
+  version = "2.8.1";
 
   outputs = [
     "bin"
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libimobiledevice";
     repo = "libplist";
     rev = finalAttrs.version;
-    hash = "sha256-Rc1KwJR+Pb2lN8019q5ywERrR7WA2LuLRiEvNsZSxXc=";
+    hash = "sha256-ZKFN8FVUNj3SiYY3lpFMYYBJ2Ji6hCxye69ROJO/pK0=";
   };
 
   nativeBuildInputs = [
