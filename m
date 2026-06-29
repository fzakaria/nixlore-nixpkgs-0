From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openccu-data: 2026.5.0 -> 2026.6.1
Date: Mon, 29 Jun 2026 19:59:26 +0000
Message-ID: <536779.patch.481929f5229c@nixpkgs.nixlore.dev>
In-Reply-To: <536779@nixpkgs.nixlore.dev>
References: <536779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536779/commits/481929f5229c4afd946fe1616f6778534500b680
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-data/compare/2026.5.0...2026.6.1

Changelog: https://github.com/SukramJ/openccu-data/blob/2026.6.1/changelog.md
---
 pkgs/development/python-modules/openccu-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-data/default.nix b/pkgs/development/python-modules/openccu-data/default.nix
index 925e79400eb1..121965f95672 100644
--- a/pkgs/development/python-modules/openccu-data/default.nix
+++ b/pkgs/development/python-modules/openccu-data/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-data";
-  version = "2026.5.0";
+  version = "2026.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-data";
     tag = finalAttrs.version;
-    hash = "sha256-jJNNpBeEQ1CPZP/5ssenXSmvC7FMbUUBhG1Ty/3hGvk=";
+    hash = "sha256-iG9TKQQH8wM9sEHfaSPfWwbledwCSS/OlnTZ059l774=";
   };
 
   build-system = [ setuptools ];
