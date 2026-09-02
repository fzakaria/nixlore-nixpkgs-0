From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddev: 1.25.3 -> 1.25.4
Date: Wed, 02 Sep 2026 16:36:40 +0000
Message-ID: <559205.patch.ec11832f3ae0@nixpkgs.nixlore.dev>
In-Reply-To: <559205@nixpkgs.nixlore.dev>
References: <559205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559205/commits/ec11832f3ae087a867a4dcceee9c4fe69bf188d0
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ddev/ddev/compare/v1.25.3...v1.25.4
---
 pkgs/by-name/dd/ddev/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
index 9afe4d5c8d6f..fdc7942dd230 100644
--- a/pkgs/by-name/dd/ddev/package.nix
+++ b/pkgs/by-name/dd/ddev/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   docker-buildx,
   fetchFromGitHub,
   installShellFiles,
@@ -18,15 +18,15 @@ let
     map (p: "${p}/libexec/docker/cli-plugins") dockerCliPlugins
   );
 in
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "ddev";
-  version = "1.25.3";
+  version = "1.25.4";
 
   src = fetchFromGitHub {
     owner = "ddev";
     repo = "ddev";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IsFay9UqvRdllLzyQLg3YUPFlg6MugYVWRXxUpBV9n0=";
+    hash = "sha256-zib7Z6BjT4NaxoRskhOKoUivq8yT3bzAI1B8Bzcy2BI=";
   };
 
   postPatch = ''
