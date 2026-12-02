From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.agentic-threat-hunting-framework: 0.24.0 -> 0.25.0
Date: Wed, 02 Dec 2026 08:35:30 +0000
Message-ID: <596487.patch.4bb9226d8152@nixpkgs.nixlore.dev>
In-Reply-To: <596487@nixpkgs.nixlore.dev>
References: <596487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596487/commits/4bb9226d8152cba78cc05097eef82e6093dfa16f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Nebulock-Inc/agentic-threat-hunting-framework/compare/v0.24.0...v0.25.0

Changelog: https://github.com/Nebulock-Inc/agentic-threat-hunting-framework/releases/tag/v0.25.0
---
 .../agentic-threat-hunting-framework/default.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/agentic-threat-hunting-framework/default.nix b/pkgs/development/python-modules/agentic-threat-hunting-framework/default.nix
index 983992a51f81..32f4faff7036 100644
--- a/pkgs/development/python-modules/agentic-threat-hunting-framework/default.nix
+++ b/pkgs/development/python-modules/agentic-threat-hunting-framework/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "agentic-threat-hunting-framework";
-  version = "0.24.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nebulock-Inc";
     repo = "agentic-threat-hunting-framework";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yw+rrY+A5XCC5x6DNI+rj6NO0y7MkDFsgzMOc34n0zw=";
+    hash = "sha256-sKb/Bdh+pCkTEko5kKW5aZLFspL0w9DCtwmanEO1i8U=";
   };
 
   build-system = [ setuptools ];
