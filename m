From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perplexity-mcp: 0-unstable-2026-10-21 -> 0-unstable-2026-11-25
Date: Thu, 03 Dec 2026 00:12:13 +0000
Message-ID: <596863.patch.a0358ed7d081@nixpkgs.nixlore.dev>
In-Reply-To: <596863@nixpkgs.nixlore.dev>
References: <596863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596863/commits/a0358ed7d08152799f2c746d91f9ff44eeb507a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perplexity-mcp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/perplexity-mcp/package.nix b/pkgs/by-name/pe/perplexity-mcp/package.nix
index 9e5db5cba97a..9928a7e236dc 100644
--- a/pkgs/by-name/pe/perplexity-mcp/package.nix
+++ b/pkgs/by-name/pe/perplexity-mcp/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "perplexity-mcp";
-  version = "0-unstable-2026-10-21";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "perplexityai";
     repo = "modelcontextprotocol";
-    rev = "cd1d27cffe56739819abb3e56a18e26dbd88c487";
-    hash = "sha256-yJyFuJFP4JXwyAPcDDS7XGc+3I6h6a4uotKsWVUmasY=";
+    rev = "51c650ae75515583d976dd473fe98d2d296c0f48";
+    hash = "sha256-qb8GSJUbmiWRcwsH1u6E/mQn4cpjvA9lGcO4pMFSqMs=";
   };
 
-  npmDepsHash = "sha256-XHV+F/rQ4fkygfXmRQWPNU6jQ7EFA2lkETMU6GGxujs=";
+  npmDepsHash = "sha256-o/IQAIPrvprH+DIsoPZklXdWs6oPh0lQbidJJUddunc=";
 
   passthru = {
     updateScript = nix-update-script {
