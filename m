From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] mcp-server-memory: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:21 +0000
Message-ID: <558890.patch.5d943d3f1958@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/5d943d3f195829551663cd75e9c425065c9aa7e1
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-memory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-memory/package.nix b/pkgs/by-name/mc/mcp-server-memory/package.nix
index 4facf89a781f..2ee48307363c 100644
--- a/pkgs/by-name/mc/mcp-server-memory/package.nix
+++ b/pkgs/by-name/mc/mcp-server-memory/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildNpmPackage,
-  typescript,
+  typescript_5,
   fetchFromGitHub,
 }:
 
@@ -17,7 +17,7 @@ buildNpmPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    typescript
+    typescript_5
   ];
 
   dontNpmPrune = true;
