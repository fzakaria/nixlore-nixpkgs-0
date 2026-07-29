From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] namecoind: 31.0 -> 31.1
Date: Wed, 29 Jul 2026 21:29:16 +0000
Message-ID: <547211.patch.99a63495fcce@nixpkgs.nixlore.dev>
In-Reply-To: <547211@nixpkgs.nixlore.dev>
References: <547211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547211/commits/99a63495fcce0aa07b6468ba7e5876f3ddb80497
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namecoind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index 465d079b0984..6db4f489064e 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -21,14 +21,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "namecoind";
-  version = "31.0";
+  version = "31.1";
 
   src = fetchFromGitHub {
     owner = "namecoin";
     repo = "namecoin-core";
     tag = "nc${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-jgkyLWJr7+wFTOazxkS8fJV4544dyIOAZf2zorL7KXY=";
+    hash = "sha256-FeFo8KqsJ/uP2IIIHlAU5IXibFiXtKAsfeDmO49wCH0=";
   };
 
   nativeBuildInputs = [
