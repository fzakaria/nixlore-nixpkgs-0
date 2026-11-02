From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 18.15.0 -> 18.16.0
Date: Mon, 02 Nov 2026 21:10:34 +0000
Message-ID: <582414.patch.3e951b752c65@nixpkgs.nixlore.dev>
In-Reply-To: <582414@nixpkgs.nixlore.dev>
References: <582414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582414/commits/3e951b752c65a21b5a56ca356a58f45fb2f11f0f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v18.16.0
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 6925a99b0125..c651ae83a54f 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -32,7 +32,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "18.15.0";
+  version = "18.16.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -41,12 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jDs0qxdslo7ocLAXkqS0FRxNn/puBzT62YIppDqakL0=";
+    hash = "sha256-hnb0yuRuuBY/DK+bLUNKFQkmBfPfAN67xOrycDL6OmA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-svleAt4fQP7JOSq1XuGkK2WyFZTDcNFNX7A/TygCniM=";
+    hash = "sha256-YSPBniKcmTXhcI5A8tO90AyrBkY3J2PYlmVlDDnJlHU=";
   };
 
   postPatch = ''
