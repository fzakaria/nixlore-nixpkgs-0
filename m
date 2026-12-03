From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyoverkiz: 2.3.2 -> 2.3.3
Date: Thu, 03 Dec 2026 08:38:05 +0000
Message-ID: <596987.patch.070ddfafa930@nixpkgs.nixlore.dev>
In-Reply-To: <596987@nixpkgs.nixlore.dev>
References: <596987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596987/commits/070ddfafa930c681dbec097d010f98bb87eea866
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iMicknl/python-overkiz-api/compare/v2.3.2...v2.3.3

Changelog: https://github.com/iMicknl/python-overkiz-api/releases/tag/v2.3.3
---
 pkgs/development/python-modules/pyoverkiz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyoverkiz/default.nix b/pkgs/development/python-modules/pyoverkiz/default.nix
index 2fbf2d0d998b..38bc929e7392 100644
--- a/pkgs/development/python-modules/pyoverkiz/default.nix
+++ b/pkgs/development/python-modules/pyoverkiz/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyoverkiz";
-  version = "2.3.2";
+  version = "2.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iMicknl";
     repo = "python-overkiz-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xEp19XOCfMcIU1s26FISC9KCzI5jexAwLzCWJWVOjv0=";
+    hash = "sha256-Kt+YsmOfprwfkD1K3pBwezDYqAWa8IqJWYYFKPml9D8=";
   };
 
   build-system = [ hatchling ];
