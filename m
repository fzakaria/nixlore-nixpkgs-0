From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arxiv-latex-cleaner: 1.0.11 -> 1.0.12
Date: Sat, 14 Nov 2026 10:28:22 +0000
Message-ID: <588060.patch.5108a4c3d9d9@nixpkgs.nixlore.dev>
In-Reply-To: <588060@nixpkgs.nixlore.dev>
References: <588060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588060/commits/5108a4c3d9d9d2845b90a8bd1c0176affcbba5de
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-research/arxiv-latex-cleaner/compare/refs/tags/v1.0.11...v1.0.12
---
 pkgs/by-name/ar/arxiv-latex-cleaner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix b/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix
index 58455588ff16..5daf3275ca7f 100644
--- a/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix
+++ b/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "arxiv-latex-cleaner";
-  version = "1.0.11";
+  version = "1.0.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-research";
     repo = "arxiv-latex-cleaner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q3vNGF9uOForLawJtp424Tv3MaVfUSqk4orv9gojm3M=";
+    hash = "sha256-TWY6glxxvlBPEzdyyWxfOEcrV6wk9BKlj+ipCe7Ww7M=";
   };
 
   build-system = with python3Packages; [
