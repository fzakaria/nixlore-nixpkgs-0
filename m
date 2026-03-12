From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-workflows: 2.15.1 -> 2.16.0
Date: Thu, 12 Mar 2026 11:25:08 +0000
Message-ID: <499225.patch.39062fa84c00@nixpkgs.nixlore.dev>
In-Reply-To: <499225@nixpkgs.nixlore.dev>
References: <499225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499225/commits/39062fa84c001ce91b619927cff5e9ff406cf884
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-workflows/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-workflows/default.nix b/pkgs/development/python-modules/llama-index-workflows/default.nix
index eb0624458b50..326a5d2703ce 100644
--- a/pkgs/development/python-modules/llama-index-workflows/default.nix
+++ b/pkgs/development/python-modules/llama-index-workflows/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-workflows";
-  version = "2.15.1";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_workflows";
     inherit (finalAttrs) version;
-    hash = "sha256-Xkba4saD06negApPr0crSqkVAms/Qb02urowexLNPn8=";
+    hash = "sha256-vk3xhEmMZJ3BVYoHR5RAKjuw61moPij/XP6Yhdl4cYc=";
   };
 
   postPatch = ''
