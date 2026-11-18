From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: 0.16.1 -> 0.16.2
Date: Wed, 18 Nov 2026 19:45:39 +0000
Message-ID: <590046.patch.479f07354a23@nixpkgs.nixlore.dev>
In-Reply-To: <590046@nixpkgs.nixlore.dev>
References: <590046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590046/commits/479f07354a23054ecbfe2b04456eca36824e6048
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.16.2/CHANGELOG.md
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 20350bffbac0..5b9507dc3ee3 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.16.1";
+  version = "0.16.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NmVhT+H3pSVUvB2hLYZYFPGbdnXSpEPcQG9w13q7XFQ=";
+    hash = "sha256-QUiFW45kS0CSMOTIUg5odZhbcub/aHDhxs5geRb2+0c=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-KO2VVoE6cuoND3INlYrQPaj9hNFpw4iNw5aGe9Ml2pE=";
+  npmDepsHash = "sha256-qEvMRNmbsL3lAQvonKBc3VQ2QrnropB51nAJoxPD994=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
