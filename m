From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] trailbase: 0.34.0 -> 0.34.1
Date: Tue, 29 Sep 2026 15:29:48 +0000
Message-ID: <568299.patch.7453f42878d3@nixpkgs.nixlore.dev>
In-Reply-To: <568299@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299/commits/7453f42878d38fab2b583c5537b6d90cdc4926f4
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/trailbaseio/trailbase/releases/tag/v0.34.1
---
 pkgs/by-name/tr/trailbase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index aeb7081fb400..cfc9adc2af92 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -22,7 +22,7 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trailbase";
-  version = "0.34.0";
+  version = "0.34.1";
 
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "trailbaseio";
     repo = "trailbase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-waUP6pItEjA3KuTcL+2rlTjnB7ciGfOwvfwutAyJvPg=";
+    hash = "sha256-qJm1vQYhE/kVZL4bUC2pMHGjw9h4E9QGZ00qwEi3los=";
     fetchSubmodules = true;
     fetchTags = true; # required for `git describe`. implies `leaveDotGit`
     postFetch = ''
