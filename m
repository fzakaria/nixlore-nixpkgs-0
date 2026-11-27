From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lint-staged: 17.6.1 -> 17.6.2
Date: Fri, 27 Nov 2026 10:26:38 +0000
Message-ID: <594053.patch.ea11fe09a875@nixpkgs.nixlore.dev>
In-Reply-To: <594053@nixpkgs.nixlore.dev>
References: <594053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594053/commits/ea11fe09a8754a2e86a382f4e9448f6621ee94da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lint-staged/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lint-staged/package.nix b/pkgs/by-name/li/lint-staged/package.nix
index ccb5b7e27f94..c381506967a1 100644
--- a/pkgs/by-name/li/lint-staged/package.nix
+++ b/pkgs/by-name/li/lint-staged/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "lint-staged";
-  version = "17.6.1";
+  version = "17.6.2";
 
   src = fetchFromGitHub {
     owner = "lint-staged";
     repo = "lint-staged";
     rev = "v${version}";
-    hash = "sha256-RwSclC86ZnQsXOOxqd/zh+1DkbZPN7WyH/wXzzQ/4fU=";
+    hash = "sha256-lPnlj1uGogLMi4MGLFD6sFqTpCcdKgtgWP3NYqZrGtY=";
   };
 
-  npmDepsHash = "sha256-SIx4IluVAk4NK2iGbwWqVrauexuvkK+Kk5m25gkfXk0=";
+  npmDepsHash = "sha256-kRMHRFL5g8eMhGC44gkq32Q8+5BFMhQBYGCnv9GVpfo=";
 
   dontNpmBuild = true;
 
