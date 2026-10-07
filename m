From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: 0.10.3 -> 0.11.0
Date: Wed, 07 Oct 2026 15:51:42 +0000
Message-ID: <571376.patch.3fb796ad576d@nixpkgs.nixlore.dev>
In-Reply-To: <571376@nixpkgs.nixlore.dev>
References: <571376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571376/commits/3fb796ad576ddf11a9630d217cb2caa82df12a02
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.11.0/CHANGELOG.md
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 6635283d5efe..62db4be30f2e 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -13,7 +13,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.10.3";
+  version = "0.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,12 +22,12 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yI/H8XPC0lLdmokePJ4qyVxaV+/PsgePzQupumm5LPQ=";
+    hash = "sha256-1wGbYm1Lncsl7EpgwrmmLJYAEplLGaSEIHU6Gv5nVkg=";
   };
 
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-uG7EkoQMVLk5CzDEbJbR5aPxeq59x4vjF21JGatxD7k=";
+  npmDepsHash = "sha256-AKY6OMZgHeyn/To/2zsmtfb5C4fKniUp8gvpEYaR7/o=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
