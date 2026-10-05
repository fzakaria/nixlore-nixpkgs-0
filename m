From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 18.5.1 -> 18.6.2
Date: Mon, 05 Oct 2026 15:13:41 +0000
Message-ID: <570546.patch.ef1505f8afbd@nixpkgs.nixlore.dev>
In-Reply-To: <570546@nixpkgs.nixlore.dev>
References: <570546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570546/commits/ef1505f8afbdc3125aaf62f0d3c7d3ad63660d07
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v18.6.2

Assisted-By: OpenAI Codex GPT-6 Luna
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index ece4d77fa38a..e6328f030934 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -32,7 +32,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "18.5.1";
+  version = "18.6.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -41,12 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mEJU2kBFDVNAs11Kk8QXcsZGRzCGAaXNqU4Ins54+aI=";
+    hash = "sha256-SeOHgxoCBdXcLlDb/EGWqnCMadygc5BSVKNwR5eCHNc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-TIH7yB9pOcoQohJq8l26ObGNMHKxO7o3sT/4JC3JUzM=";
+    hash = "sha256-TlarRwxws2WuwkxZv2LALeH7NotWtwMgCQxhLue80EE=";
   };
 
   postPatch = ''
