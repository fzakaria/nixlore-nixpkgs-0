From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raze: 1.11.0 -> 1.11.0-unstable-2025-11-19
Date: Sun, 21 Dec 2025 21:54:37 +0000
Message-ID: <473093.patch.e57577ad14d5@nixpkgs.nixlore.dev>
In-Reply-To: <473093@nixpkgs.nixlore.dev>
References: <473093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473093/commits/e57577ad14d5f88c4dbcf1e6c8c74c7fa654ed8a
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building on gcc15
---
 pkgs/by-name/ra/raze/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raze/package.nix b/pkgs/by-name/ra/raze/package.nix
index 70f394550da9..37d5249f89e5 100644
--- a/pkgs/by-name/ra/raze/package.nix
+++ b/pkgs/by-name/ra/raze/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "raze";
-  version = "1.11.0";
+  version = "1.11.0-unstable-2025-11-19";
 
   src = fetchFromGitHub {
     owner = "ZDoom";
     repo = "Raze";
-    tag = finalAttrs.version;
-    hash = "sha256-P8iwCkLch8054PwnGmgqTPWA8O2yyMruDeUDJGxDI2Q=";
+    rev = "76fe82f5eb318fdeb30ba9fb27093a9a10bc3821";
+    hash = "sha256-QCxszreIExqWVVJL8GFNzfayeSwaelhGpimqn3spEJY=";
     leaveDotGit = true;
     postFetch = ''
       cd $out
