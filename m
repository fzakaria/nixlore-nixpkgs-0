From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] vscode-css-languageserver: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:25 +0000
Message-ID: <558890.patch.99fd19965ac5@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/99fd19965ac5d70a6aac3e3e0a88d93a1ac32445
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-css-languageserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-css-languageserver/package.nix b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
index db88ec9ba57d..8696dec6022e 100644
--- a/pkgs/by-name/vs/vscode-css-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   nodejs,
-  typescript,
+  typescript_5,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
-    typescript
+    typescript_5
   ];
 
   buildPhase = ''
