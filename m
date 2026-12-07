From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lint-staged: 17.6.2 -> 17.7.0
Date: Mon, 07 Dec 2026 11:16:39 +0000
Message-ID: <598718.patch.c64c632dcea8@nixpkgs.nixlore.dev>
In-Reply-To: <598718@nixpkgs.nixlore.dev>
References: <598718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598718/commits/c64c632dcea8eced74b90c53cd2a0894669a8aef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lint-staged/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lint-staged/package.nix b/pkgs/by-name/li/lint-staged/package.nix
index c381506967a1..a7bf9f1cf772 100644
--- a/pkgs/by-name/li/lint-staged/package.nix
+++ b/pkgs/by-name/li/lint-staged/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "lint-staged";
-  version = "17.6.2";
+  version = "17.7.0";
 
   src = fetchFromGitHub {
     owner = "lint-staged";
     repo = "lint-staged";
     rev = "v${version}";
-    hash = "sha256-lPnlj1uGogLMi4MGLFD6sFqTpCcdKgtgWP3NYqZrGtY=";
+    hash = "sha256-tMuJHEeyu38CHgjtN+7Yg28bBGr3XEOllEhrYhc+rIw=";
   };
 
-  npmDepsHash = "sha256-kRMHRFL5g8eMhGC44gkq32Q8+5BFMhQBYGCnv9GVpfo=";
+  npmDepsHash = "sha256-cnyEBHqOKeyUSK+OVAp3Bg68j4+eit62VLzk1PdrHIY=";
 
   dontNpmBuild = true;
 
