From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycfmodel: 2.1.1 -> 2.1.2
Date: Sat, 15 Aug 2026 10:31:59 +0000
Message-ID: <552941.patch.944bf4a8b14f@nixpkgs.nixlore.dev>
In-Reply-To: <552941@nixpkgs.nixlore.dev>
References: <552941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552941/commits/944bf4a8b14f4801d01a8f63bb4422d6e77e17c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Skyscanner/pycfmodel/compare/v2.1.1...v2.1.2

Changelog: https://github.com/Skyscanner/pycfmodel/releases/tag/v2.1.2
---
 pkgs/development/python-modules/pycfmodel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycfmodel/default.nix b/pkgs/development/python-modules/pycfmodel/default.nix
index 4bd9057b9d9b..641fedb4b3ce 100644
--- a/pkgs/development/python-modules/pycfmodel/default.nix
+++ b/pkgs/development/python-modules/pycfmodel/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycfmodel";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Skyscanner";
     repo = "pycfmodel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fI6CeBJc1ry0vbXCxq7sfGiNDIrb3TiyimNacoOg8Lw=";
+    hash = "sha256-JtURuaCP7xJvBsHheuuJgGlTrvVoUyI/Uv7ndNPNlBo=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
