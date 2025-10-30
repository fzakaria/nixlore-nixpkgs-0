From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.watergate-local-api: 2024.4.1 -> 2025.1.0
Date: Thu, 30 Oct 2025 02:05:47 +0000
Message-ID: <456875.patch.16a364eb66e5@nixpkgs.nixlore.dev>
In-Reply-To: <456875@nixpkgs.nixlore.dev>
References: <456875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456875/commits/16a364eb66e5ccbc3640ba644e4ae146ac68dd6b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/watergate-ai/watergate-local-api-python/compare/2024.4.1...2025.1.0

Changelog: https://github.com/watergate-ai/watergate-local-api-python/releases/tag/2025.1.0
---
 .../python-modules/watergate-local-api/default.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/watergate-local-api/default.nix b/pkgs/development/python-modules/watergate-local-api/default.nix
index d8d2d4a2e2bd..ac7435549ac3 100644
--- a/pkgs/development/python-modules/watergate-local-api/default.nix
+++ b/pkgs/development/python-modules/watergate-local-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "watergate-local-api";
-  version = "2024.4.1";
+  version = "2025.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "watergate-ai";
     repo = "watergate-local-api-python";
     tag = version;
-    hash = "sha256-zEbujtXTXjRRzpNdowh7xjBvCxwp7Z1QYRm6ZM8rFR8=";
+    hash = "sha256-px1vtWGW9JlU9ZXvmTq9YXZDmWIU0xYy3KOyamGyY74=";
   };
 
   build-system = [ setuptools ];
@@ -36,6 +36,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/watergate-ai/watergate-local-api-python/releases/tag/${src.tag}";
     description = "Python package to interact with the Watergate Local API";
     homepage = "https://github.com/watergate-ai/watergate-local-api-python";
     license = lib.licenses.gpl3Only;
