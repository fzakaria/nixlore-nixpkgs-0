From: "Muhammad Talal Anwar" <noreply@talal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibtex-tidy: 1.14.0 -> 1.15.1
Date: Tue, 24 Nov 2026 09:26:53 +0000
Message-ID: <592501.patch.f7a8fab784d9@nixpkgs.nixlore.dev>
In-Reply-To: <592501@nixpkgs.nixlore.dev>
References: <592501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592501/commits/f7a8fab784d9096dfe615e2cc972502e766b41c5
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibtex-tidy/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bi/bibtex-tidy/package.nix b/pkgs/by-name/bi/bibtex-tidy/package.nix
index 24d58f7c7299..9f67c7d865ee 100644
--- a/pkgs/by-name/bi/bibtex-tidy/package.nix
+++ b/pkgs/by-name/bi/bibtex-tidy/package.nix
@@ -8,20 +8,16 @@
 
 buildNpmPackage rec {
   pname = "bibtex-tidy";
-  version = "1.14.0";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "FlamingTempura";
     repo = "bibtex-tidy";
     rev = "v${version}";
-    hash = "sha256-sMgy29deEfc3DFSC0Z4JZCeNAFpBKNYj+mJnFI1pSY4=";
+    hash = "sha256-iCdLxQJZsMPRzEAB1uiuxNWu+urrP88Z6qhHQj/xSFs=";
   };
 
-  npmDepsHash = "sha256-FKde5/ZZcS5g0fUaDjhRlKGLiS8kk1PvkZw9PUmvAAE=";
-
-  env = {
-    PUPPETEER_SKIP_DOWNLOAD = true;
-  };
+  npmDepsHash = "sha256-0nxqPpKM54MApd6X9/U7Eo/qnr0ya4BXi8OnsWDXha8=";
 
   passthru.tests = {
     version = testers.testVersion {
