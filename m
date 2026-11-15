From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lint-staged: 17.6.0 -> 17.6.1
Date: Sun, 15 Nov 2026 21:41:09 +0000
Message-ID: <588767.patch.abbc9570e478@nixpkgs.nixlore.dev>
In-Reply-To: <588767@nixpkgs.nixlore.dev>
References: <588767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588767/commits/abbc9570e4780ab647357f8632c79e58b4a84d7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lint-staged/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lint-staged/package.nix b/pkgs/by-name/li/lint-staged/package.nix
index 17accc7f8053..ccb5b7e27f94 100644
--- a/pkgs/by-name/li/lint-staged/package.nix
+++ b/pkgs/by-name/li/lint-staged/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "lint-staged";
-  version = "17.6.0";
+  version = "17.6.1";
 
   src = fetchFromGitHub {
     owner = "lint-staged";
     repo = "lint-staged";
     rev = "v${version}";
-    hash = "sha256-dUZMViPdT0mjqAs5boofuJs8qSH0QPZVts7PRJrIa6k=";
+    hash = "sha256-RwSclC86ZnQsXOOxqd/zh+1DkbZPN7WyH/wXzzQ/4fU=";
   };
 
-  npmDepsHash = "sha256-Utc/SknTuV706dNjVUwE6ad85O3Ud4HRVDBiKblgdw0=";
+  npmDepsHash = "sha256-SIx4IluVAk4NK2iGbwWqVrauexuvkK+Kk5m25gkfXk0=";
 
   dontNpmBuild = true;
 
