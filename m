From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpupad: 3.1.0 -> 3.4.0
Date: Sat, 25 Apr 2026 22:38:34 +0000
Message-ID: <513507.patch.c75c144d6e64@nixpkgs.nixlore.dev>
In-Reply-To: <513507@nixpkgs.nixlore.dev>
References: <513507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513507/commits/c75c144d6e642273c5e65ff70d5aabca318865bd
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
> https://github.com/houmain/gpupad/releases/tag/3.4.0
> https://github.com/houmain/gpupad/releases/tag/3.3.0
> https://github.com/houmain/gpupad/releases/tag/3.2.0

Diff: https://github.com/houmain/gpupad/compare/3.1.0...3.4.0
---
 pkgs/by-name/gp/gpupad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpupad/package.nix b/pkgs/by-name/gp/gpupad/package.nix
index 7a4def555547..91858873a9de 100644
--- a/pkgs/by-name/gp/gpupad/package.nix
+++ b/pkgs/by-name/gp/gpupad/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpupad";
-  version = "3.1.0";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "gpupad";
     tag = finalAttrs.version;
-    hash = "sha256-eZ9RhFPk7eV5xmp112E71xOc55GFkI0G8WTvyjxqGsM=";
+    hash = "sha256-7WdEdVe2lkCDHKkZpN3QTdQtsVWXdcQ3tdKd8vd1xAc=";
     fetchSubmodules = true;
   };
 
