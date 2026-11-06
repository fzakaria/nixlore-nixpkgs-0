From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.aiopowerwall: 0.4.1 -> 0.10.0
Date: Fri, 06 Nov 2026 01:24:00 +0000
Message-ID: <583840.patch.58f29fab987b@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/58f29fab987b7630fa0da315c0c472ee5dddfed6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Teslemetry/aiopowerwall/compare/v0.4.1...v0.10.0

Changelog: https://github.com/Teslemetry/aiopowerwall/releases/tag/v0.10.0
---
 pkgs/development/python-modules/aiopowerwall/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopowerwall/default.nix b/pkgs/development/python-modules/aiopowerwall/default.nix
index 7769c7cf8b3e..3831d4657621 100644
--- a/pkgs/development/python-modules/aiopowerwall/default.nix
+++ b/pkgs/development/python-modules/aiopowerwall/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiopowerwall";
-  version = "0.4.1";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "aiopowerwall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I1TdmsMgCGzBMAnx+QUTHB4UmxunmYnf+VS11kPrc8o=";
+    hash = "sha256-be6q7Wn8OMHMPkNJSR/E4Ah0j4Clz9dj1YG4irpLqW8=";
   };
 
   build-system = [ hatchling ];
