From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: 0.18.1 -> 0.18.2
Date: Mon, 30 Nov 2026 15:23:40 +0000
Message-ID: <595612.patch.d230f4fd8b10@nixpkgs.nixlore.dev>
In-Reply-To: <595612@nixpkgs.nixlore.dev>
References: <595612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595612/commits/d230f4fd8b10dfd52af655515051cc5b866ae5af
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.18.1...v0.18.2

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.18.2/CHANGELOG.md
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 1caae9bfe319..451f2e8e094a 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.18.1";
+  version = "0.18.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WUJIjIvTIKFgA42ypVdnw4c0p/tQTDVb7m6nIGAX0uk=";
+    hash = "sha256-hVS7jexuSbCUu14S4gOoHvelY4o5HTcKkiaP01SVemY=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-ZRO7jRu+2l/SDht7GQT6z+PokN0sIF9v1bGr3/0RKOY=";
+  npmDepsHash = "sha256-ePhqN/J3PZQf2wWNt3rvbf2TzGUhr1i0GHY+eGX03A4=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
