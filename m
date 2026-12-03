From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.aiothreema: 0.2.0 -> 0.3.0
Date: Thu, 03 Dec 2026 01:24:39 +0000
Message-ID: <596878.patch.a6a85ad4079a@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/a6a85ad4079aecf3c1e0c13c5f0712d61a734d9d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LukasQ/aiothreema/compare/v0.2.0...v0.3.0

Changelog: https://github.com/LukasQ/aiothreema/releases/tag/v0.3.0
---
 pkgs/development/python-modules/aiothreema/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiothreema/default.nix b/pkgs/development/python-modules/aiothreema/default.nix
index 5754a42b8562..e02b93d2b6a2 100644
--- a/pkgs/development/python-modules/aiothreema/default.nix
+++ b/pkgs/development/python-modules/aiothreema/default.nix
@@ -7,18 +7,19 @@
   pynacl,
   pytest-asyncio,
   pytestCheckHook,
+  segno,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiothreema";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LukasQ";
     repo = "aiothreema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JMnw6zQlMXbtCHrCo2CRBZPS7iSCYsguAvWj5dNDrrw=";
+    hash = "sha256-VHZhb3mJc7DA7utcJ+ZDM6cevIuev+30NiZvROdwAlE=";
   };
 
   build-system = [ hatchling ];
@@ -26,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     pynacl
+    segno
   ];
 
   nativeCheckInputs = [
