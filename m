From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libeconf: 0.8.5 -> 0.8.6
Date: Sun, 18 Oct 2026 11:11:57 +0000
Message-ID: <575570.patch.b0ebb5df684f@nixpkgs.nixlore.dev>
In-Reply-To: <575570@nixpkgs.nixlore.dev>
References: <575570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575570/commits/b0ebb5df684f92a19a2d4ea1b9343ef6fcf53bad
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libeconf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libeconf/package.nix b/pkgs/by-name/li/libeconf/package.nix
index 1b71f2fec538..38e563231877 100644
--- a/pkgs/by-name/li/libeconf/package.nix
+++ b/pkgs/by-name/li/libeconf/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libeconf";
-  version = "0.8.5";
+  version = "0.8.6";
 
   src = fetchFromGitHub {
     owner = "openSUSE";
     repo = "libeconf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FR0oLGF0q2WPsZtQK2KGVeqh2UaBiEYNd5pLfNq+zGc=";
+    hash = "sha256-2x/PVDg/H9+u7FJKHbjLLLM++FGFe0mXY9mYKCrD6kw=";
   };
 
   # unsupported flags that we can just remove
