From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycfmodel: 2.1.2 -> 2.1.3
Date: Wed, 30 Sep 2026 10:48:58 +0000
Message-ID: <568584.patch.aaabf0623c1a@nixpkgs.nixlore.dev>
In-Reply-To: <568584@nixpkgs.nixlore.dev>
References: <568584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568584/commits/aaabf0623c1a60278ae71202a2e7cf9d56aad9f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Skyscanner/pycfmodel/compare/v2.1.2...v2.1.3

Changelog: https://github.com/Skyscanner/pycfmodel/releases/tag/v2.1.3
---
 pkgs/development/python-modules/pycfmodel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycfmodel/default.nix b/pkgs/development/python-modules/pycfmodel/default.nix
index 641fedb4b3ce..3713811b3085 100644
--- a/pkgs/development/python-modules/pycfmodel/default.nix
+++ b/pkgs/development/python-modules/pycfmodel/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycfmodel";
-  version = "2.1.2";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Skyscanner";
     repo = "pycfmodel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JtURuaCP7xJvBsHheuuJgGlTrvVoUyI/Uv7ndNPNlBo=";
+    hash = "sha256-XXuTbe9+fAKP6ikeoHlA9TWMEdP3qlpWQgP7MOawE14=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
