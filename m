From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyoverkiz: 2.3.1 -> 2.3.2
Date: Mon, 09 Nov 2026 09:35:42 +0000
Message-ID: <585337.patch.3981d9ce4e23@nixpkgs.nixlore.dev>
In-Reply-To: <585337@nixpkgs.nixlore.dev>
References: <585337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585337/commits/3981d9ce4e23362d103fa2daf5698f9b6c757d81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iMicknl/python-overkiz-api/compare/v2.3.1...v2.3.2

Changelog: https://github.com/iMicknl/python-overkiz-api/releases/tag/v2.3.2
---
 pkgs/development/python-modules/pyoverkiz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyoverkiz/default.nix b/pkgs/development/python-modules/pyoverkiz/default.nix
index 3c1f9056dd0d..2fbf2d0d998b 100644
--- a/pkgs/development/python-modules/pyoverkiz/default.nix
+++ b/pkgs/development/python-modules/pyoverkiz/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyoverkiz";
-  version = "2.3.1";
+  version = "2.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iMicknl";
     repo = "python-overkiz-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MOXuqo8HYpzyQmICQox9LbZtvJugAy+hTsToQ04K2HU=";
+    hash = "sha256-xEp19XOCfMcIU1s26FISC9KCzI5jexAwLzCWJWVOjv0=";
   };
 
   build-system = [ hatchling ];
