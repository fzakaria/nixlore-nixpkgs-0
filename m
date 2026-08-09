From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.openccu-data: 2026.6.1 -> 2026.7.2
Date: Sun, 09 Aug 2026 19:04:36 +0000
Message-ID: <550874.patch.888dd5550c06@nixpkgs.nixlore.dev>
In-Reply-To: <550874@nixpkgs.nixlore.dev>
References: <550874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550874/commits/888dd5550c06cf0c0040fb0aa051603212e74bce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-data/compare/2026.6.1...2026.7.2

Changelog: https://github.com/SukramJ/openccu-data/blob/2026.7.2/changelog.md
---
 pkgs/development/python-modules/openccu-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-data/default.nix b/pkgs/development/python-modules/openccu-data/default.nix
index 121965f95672..0e10d3df3978 100644
--- a/pkgs/development/python-modules/openccu-data/default.nix
+++ b/pkgs/development/python-modules/openccu-data/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-data";
-  version = "2026.6.1";
+  version = "2026.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-data";
     tag = finalAttrs.version;
-    hash = "sha256-iG9TKQQH8wM9sEHfaSPfWwbledwCSS/OlnTZ059l774=";
+    hash = "sha256-24SiMRrmbrta4ojtdg9o3nddq10qznMVVegDDz2wX1I=";
   };
 
   build-system = [ setuptools ];
