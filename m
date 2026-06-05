From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topydo: 0.16 -> debian/0.16+dfsg1-1
Date: Fri, 05 Jun 2026 01:17:40 +0000
Message-ID: <528178.patch.c5ff5417c23d@nixpkgs.nixlore.dev>
In-Reply-To: <528178@nixpkgs.nixlore.dev>
References: <528178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528178/commits/c5ff5417c23df49d43607a03ffbf6411ca9090ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topydo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/topydo/package.nix b/pkgs/by-name/to/topydo/package.nix
index cd5844f1757e..3cd9ec9d71a5 100644
--- a/pkgs/by-name/to/topydo/package.nix
+++ b/pkgs/by-name/to/topydo/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "topydo";
-  version = "0.16";
+  version = "debian/0.16+dfsg1-1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "topydo";
     repo = "topydo";
     tag = finalAttrs.version;
-    hash = "sha256-f31tp4VBMv1usViYN50IaGeyQpo3oRSf/WDz99UEpss=";
+    hash = "sha256-+i0Bql+4cZ8K6aE4CkIBrf37QkBZHeh87cJZiWHeMi0=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
