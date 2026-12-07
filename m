From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibtex-tidy: 1.15.1 -> 1.16.0
Date: Mon, 07 Dec 2026 02:14:51 +0000
Message-ID: <598558.patch.7ba73cd6c0bc@nixpkgs.nixlore.dev>
In-Reply-To: <598558@nixpkgs.nixlore.dev>
References: <598558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598558/commits/7ba73cd6c0bc360872817ef3129252498087ca43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibtex-tidy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bibtex-tidy/package.nix b/pkgs/by-name/bi/bibtex-tidy/package.nix
index 9f67c7d865ee..8d5c6d948faa 100644
--- a/pkgs/by-name/bi/bibtex-tidy/package.nix
+++ b/pkgs/by-name/bi/bibtex-tidy/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "bibtex-tidy";
-  version = "1.15.1";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     owner = "FlamingTempura";
     repo = "bibtex-tidy";
     rev = "v${version}";
-    hash = "sha256-iCdLxQJZsMPRzEAB1uiuxNWu+urrP88Z6qhHQj/xSFs=";
+    hash = "sha256-0a3yyC7FQBNQeIyFitb/Afs0MPz7PWofphqDJiST+0k=";
   };
 
-  npmDepsHash = "sha256-0nxqPpKM54MApd6X9/U7Eo/qnr0ya4BXi8OnsWDXha8=";
+  npmDepsHash = "sha256-NdqMYbmXwyjac5QOSgzbizefvEOb6EFg4kobnRL0Hf0=";
 
   passthru.tests = {
     version = testers.testVersion {
