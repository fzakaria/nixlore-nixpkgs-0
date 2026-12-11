From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: 3.6.4 -> 3.6.6
Date: Fri, 11 Dec 2026 09:02:42 +0000
Message-ID: <600688.patch.a332c1f4c47a@nixpkgs.nixlore.dev>
In-Reply-To: <600688@nixpkgs.nixlore.dev>
References: <600688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600688/commits/a332c1f4c47a8471308213820dae5b8249f5e9fd
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/argoproj/argo-cd/compare/v3.6.4...v3.6.6
---
 pkgs/by-name/ar/argocd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 0f7ed2f04b79..85251025bd8d 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "argocd";
-  version = "3.6.4";
+  version = "3.6.6";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j2eNHQ0QPWudY7yEqFIZltJuGwSA7JQyVVkFosLRyGM=";
+    hash = "sha256-CKJWGHlF/rGRIyb8ZVulz4MFTv+61RiuN5zKDwoKRXM=";
   };
 
   ui = stdenv.mkDerivation (uiAttrs: {
