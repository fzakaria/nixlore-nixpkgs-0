From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbot: 3.0.2 -> 3.1.0
Date: Sat, 14 Nov 2026 14:43:52 +0000
Message-ID: <588209.patch.e91afd6c66b7@nixpkgs.nixlore.dev>
In-Reply-To: <588209@nixpkgs.nixlore.dev>
References: <588209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588209/commits/e91afd6c66b789bbad436fea583dd4f29ac27aff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/blacklanternsecurity/bbot/releases/tag/v3.1.0
---
 pkgs/by-name/bb/bbot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bb/bbot/package.nix b/pkgs/by-name/bb/bbot/package.nix
index bd2b8f321a30..123210663375 100644
--- a/pkgs/by-name/bb/bbot/package.nix
+++ b/pkgs/by-name/bb/bbot/package.nix
@@ -6,12 +6,12 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "bbot";
-  version = "3.0.2";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-kr1nKzBtUA2LJHh+43UP8DF6NHtmMish2uQyOvzxHEU=";
+    hash = "sha256-XhfM8gI5p7ZOPn+mnB4Rg/VEieXk1FLjdwa8YoHcSeI=";
   };
 
   pythonRelaxDeps = [
