From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] baddns: 1.11.236 -> 1.12.294
Date: Fri, 17 Oct 2025 10:39:48 +0000
Message-ID: <452894.patch.ab21e8e0ad8a@nixpkgs.nixlore.dev>
In-Reply-To: <452894@nixpkgs.nixlore.dev>
References: <452894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452894/commits/ab21e8e0ad8ac1f6fd6c767ee3ed1c2b5a4dca82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/blacklanternsecurity/baddns/compare/1.11.236...1.12.294

Changelog: https://github.com/blacklanternsecurity/baddns/releases/tag/1.12.294
---
 pkgs/by-name/ba/baddns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/baddns/package.nix b/pkgs/by-name/ba/baddns/package.nix
index 2aafc6a8c684..543036b7291e 100644
--- a/pkgs/by-name/ba/baddns/package.nix
+++ b/pkgs/by-name/ba/baddns/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "baddns";
-  version = "1.11.236";
+  version = "1.12.294";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "baddns";
     tag = version;
-    hash = "sha256-GaUZ3WLIxACsdSe262Ie1R1m8K/5X2ILGs6PWm/poUI=";
+    hash = "sha256-HAVoCyI7yxCdAR4qq7yXJz3YxkPnhBdeXLJZmzZpwF4=";
   };
 
   pythonRelaxDeps = true;
