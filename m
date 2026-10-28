From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] namecoind: 31.1 -> 32.0
Date: Wed, 28 Oct 2026 01:03:35 +0000
Message-ID: <579876.patch.774bb7a0d31a@nixpkgs.nixlore.dev>
In-Reply-To: <579876@nixpkgs.nixlore.dev>
References: <579876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579876/commits/774bb7a0d31a9c6d167645b323c50c67f327b69a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namecoind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index 6db4f489064e..06276d3cf5ea 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -21,14 +21,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "namecoind";
-  version = "31.1";
+  version = "32.0";
 
   src = fetchFromGitHub {
     owner = "namecoin";
     repo = "namecoin-core";
     tag = "nc${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-FeFo8KqsJ/uP2IIIHlAU5IXibFiXtKAsfeDmO49wCH0=";
+    hash = "sha256-7U9o3+u3xn47dfcXXoZqOLRbUWI+kKL8ANbVTUj9++c=";
   };
 
   nativeBuildInputs = [
