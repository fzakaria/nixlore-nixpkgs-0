From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shelfmark: 1.7.0 -> 1.7.2
Date: Tue, 01 Dec 2026 06:50:17 +0000
Message-ID: <595978.patch.62592764dbe2@nixpkgs.nixlore.dev>
In-Reply-To: <595978@nixpkgs.nixlore.dev>
References: <595978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595978/commits/62592764dbe22effd5f7d6eda24d44a6d3e869ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shelfmark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index a583b13ccdb4..7170169b4a16 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -41,13 +41,13 @@ let
     publicsuffixlist
   ];
 
-  version = "1.7.0";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "calibrain";
     repo = "shelfmark";
     tag = "v${version}";
-    hash = "sha256-n0NB1pY8smabkWh+ecXXnBqkjRetfIA+8wYCUj3jo90=";
+    hash = "sha256-EEClImnY9xW4qOzfCLCFgrp9gbxdMGWOQzXolkxVa+I=";
   };
 
   frontend = buildNpmPackage (finalAttrs: {
@@ -56,7 +56,7 @@ let
 
     sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
-    npmDepsHash = "sha256-YhYzzLRJkRG56N1xmRC8GHIaiJP3rQakO4RSYK0mZWA=";
+    npmDepsHash = "sha256-uVbsjh0lKPzYD+2OWv6+FYFkgBqmN5OgdLGu87+qc7Q=";
 
     installPhase = ''
       runHook preInstall
