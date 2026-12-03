From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.irm-kmi-api: 1.1.1 -> 1.2.0
Date: Thu, 03 Dec 2026 01:25:09 +0000
Message-ID: <596878.patch.fc2263d0c6a7@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/fc2263d0c6a7c97c4a16fd47e398551dd16fd231
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jdejaegh/irm-kmi-api/compare/1.1.1...1.2.0

Changelog: https://github.com/jdejaegh/irm-kmi-api/releases/tag/1.2.0
---
 pkgs/development/python-modules/irm-kmi-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/irm-kmi-api/default.nix b/pkgs/development/python-modules/irm-kmi-api/default.nix
index c37213c348c9..2a57df594151 100644
--- a/pkgs/development/python-modules/irm-kmi-api/default.nix
+++ b/pkgs/development/python-modules/irm-kmi-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "irm-kmi-api";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdejaegh";
     repo = "irm-kmi-api";
     tag = version;
-    hash = "sha256-RJMIXisgG4ybynsm7kCrN8zOU0EJv7a1Q74l+edxH/E=";
+    hash = "sha256-H1IEpGYpuBBsb4me6WBLJxAK8B8B4bhWNMpdTqYnJ6s=";
   };
 
   build-system = [ setuptools ];
