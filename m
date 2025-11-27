From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tandoor-recipes: 2.3.3 -> 2.3.6
Date: Thu, 27 Nov 2025 22:20:38 +0000
Message-ID: <465754.patch.6285a8e610fe@nixpkgs.nixlore.dev>
In-Reply-To: <465754@nixpkgs.nixlore.dev>
References: <465754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465754/commits/6285a8e610fe8f204af582d9bba644d7db8c3f03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TandoorRecipes/recipes/releases/tag/2.3.6
Diff: https://github.com/TandoorRecipes/recipes/compare/2.3.3...2.3.6
(cherry picked from commit 4b716021dc10f0ff95f94fa65fcd1592b45b75b3)
---
 pkgs/by-name/ta/tandoor-recipes/common.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tandoor-recipes/common.nix b/pkgs/by-name/ta/tandoor-recipes/common.nix
index 721cf51303b6..68f172173c15 100644
--- a/pkgs/by-name/ta/tandoor-recipes/common.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/common.nix
@@ -1,15 +1,15 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "2.3.3";
+  version = "2.3.6";
 
   src = fetchFromGitHub {
     owner = "TandoorRecipes";
     repo = "recipes";
     tag = version;
-    hash = "sha256-N9eHoQyNPbjf4XrdNvTuMKs866mO+jgn2zRkXLAMtb8=";
+    hash = "sha256-DWPy4wse9sAr/xmZuNRXy4kYTD5elGx9QiXmJKrw860=";
   };
 
-  yarnHash = "sha256-1p79Bdsn6KDApYKz9BAwrA97svbB8ub+Wl49MTIumW8=";
+  yarnHash = "sha256-++Si9U9Ouz9LpeemtqzIiQIpuhbSJkruKlVR1WSgQfo=";
 
   meta = {
     homepage = "https://tandoor.dev/";
