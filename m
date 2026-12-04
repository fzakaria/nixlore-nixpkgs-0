From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.19.7 -> 1.20.0
Date: Fri, 04 Dec 2026 11:09:45 +0000
Message-ID: <597461.patch.e6a474c60231@nixpkgs.nixlore.dev>
In-Reply-To: <597461@nixpkgs.nixlore.dev>
References: <597461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597461/commits/e6a474c602310cce9199a8ecff67cdc8951d95bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Samsung/CredSweeper/compare/v1.19.7...v1.20.0

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.20.0
---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index eba557af2e7e..404910a59797 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.19.7";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6tLwogkV8R7A9lM9Gg1vDn1LxMB7yFxqTr2qSF/uKIM=";
+    hash = "sha256-Urmi9/LBrySZ39Ll/NlYrj30YTEYNY+57fOGi0jZQ4w=";
   };
 
   build-system = [ hatchling ];
