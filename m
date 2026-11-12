From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: 44.216.0 -> 44.236.2
Date: Thu, 12 Nov 2026 16:40:40 +0000
Message-ID: <587268.patch.ee1c2fa69a4b@nixpkgs.nixlore.dev>
In-Reply-To: <587268@nixpkgs.nixlore.dev>
References: <587268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587268/commits/ee1c2fa69a4b9580c0f482cd7360f2768ef9359a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/renovatebot/renovate/compare/44.216.0...44.236.2

Changelog: https://github.com/renovatebot/renovate/releases/tag/44.236.2
---
 pkgs/by-name/re/renovate/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index b79be3fff2d6..e430a5588c3f 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
-  nodejs_24,
+  nodejs_26,
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -17,12 +17,12 @@
 }:
 
 let
-  nodejs = nodejs_24;
+  nodejs = nodejs_26;
   pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "44.216.0";
+  version = "44.236.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-FPRHXWcHgBnDSads+S8w3zT/MZIc6fXljbr3MOnDQpI=";
+    hash = "sha256-OxwVQQ+dGLIalWV1isP1WCNCTg/H2M1yYucSvuVKeqo=";
   };
 
   postPatch = ''
@@ -55,8 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-rCOThd1yIpHocL0NVRbHZjGjbOQcV7B5KEQzU+eIYvA=";
+    fetcherVersion = 5;
+    hash = "sha256-Z2YLkwWmrH4vLlzMz71THnDecNZZ1HpnQMuxRHovo7E=";
   };
 
   env.COREPACK_ENABLE_STRICT = 0;
