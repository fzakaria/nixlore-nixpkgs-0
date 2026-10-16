From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ty: 0.0.88 -> 0.0.89
Date: Fri, 16 Oct 2026 13:09:02 +0000
Message-ID: <574839.patch.04447e98784f@nixpkgs.nixlore.dev>
In-Reply-To: <574839@nixpkgs.nixlore.dev>
References: <574839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574839/commits/04447e98784f2ae55db7c4cacaceaaf1b0f9d7be
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astral-sh/ty/releases/tag/0.0.89
Diff: https://github.com/astral-sh/ty/compare/0.0.88...0.0.89
---
 pkgs/by-name/ty/ty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index ef74a33878ec..e1842a752357 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -18,7 +18,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ty";
-  version = "0.0.88";
+  version = "0.0.89";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "ty";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-0GE9wc8t4fAAbotdsYsNVL5bVQJiLIZTZMdYwuZSARw=";
+    hash = "sha256-fOXiJT/fcNzDuY/vcXh7NX/nYOB3PAMQ2PQhywMGlzg=";
   };
 
   # For Darwin platforms, remove the integration test for file notifications,
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--package=ty" ];
 
-  cargoHash = "sha256-AJKkR3e9IjKOSQJqUPOBObce4YJeiqoe+RcDd1sxt7M=";
+  cargoHash = "sha256-ReUgCkoWNvoN/tCXSm0mwJm3amyDGA1CScf3Tzud6EM=";
 
   nativeBuildInputs = [ installShellFiles ];
   buildInputs = [ rust-jemalloc-sys ];
