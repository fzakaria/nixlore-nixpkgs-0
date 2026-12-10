From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.20.0 -> 1.20.1
Date: Thu, 10 Dec 2026 08:00:35 +0000
Message-ID: <600217.patch.8991d143cdcc@nixpkgs.nixlore.dev>
In-Reply-To: <600217@nixpkgs.nixlore.dev>
References: <600217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600217/commits/8991d143cdccbbf227e663cc75ce95e7f0356626
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Samsung/CredSweeper/compare/v1.20.0...v1.20.1

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.20.1
---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index 404910a59797..26a1524caa67 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.20.0";
+  version = "1.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Urmi9/LBrySZ39Ll/NlYrj30YTEYNY+57fOGi0jZQ4w=";
+    hash = "sha256-EgpoeqEvBFZ4DaouancipPuCIVr9+kFvApzGYOMSP1c=";
   };
 
   build-system = [ hatchling ];
