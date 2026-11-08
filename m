From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] namecoind: 32.0 -> 32.1
Date: Sun, 08 Nov 2026 18:57:01 +0000
Message-ID: <585049.patch.ee8354b5e139@nixpkgs.nixlore.dev>
In-Reply-To: <585049@nixpkgs.nixlore.dev>
References: <585049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585049/commits/ee8354b5e139018852efcab1329d22dcbf49314b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namecoind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index 8c276c6f280a..3814b7bdd128 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -21,14 +21,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "namecoind";
-  version = "32.0";
+  version = "32.1";
 
   src = fetchFromGitHub {
     owner = "namecoin";
     repo = "namecoin-core";
     tag = "nc${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-7U9o3+u3xn47dfcXXoZqOLRbUWI+kKL8ANbVTUj9++c=";
+    hash = "sha256-ty0TTWhzYGfsRk+DAB4+3GsHjvCblzqrW/6pc+8cnls=";
   };
 
   nativeBuildInputs = [
