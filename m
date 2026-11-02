From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-fullykiosk: 0.0.16 -> 0.0.17
Date: Mon, 02 Nov 2026 22:57:01 +0000
Message-ID: <582448.patch.6eef488baa83@nixpkgs.nixlore.dev>
In-Reply-To: <582448@nixpkgs.nixlore.dev>
References: <582448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582448/commits/6eef488baa83006db421d09918446c3b2c17e730
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cgarwood/python-fullykiosk/compare/0.0.16...0.0.17

Changelog: https://github.com/cgarwood/python-fullykiosk/releases/tag/0.0.17
---
 pkgs/development/python-modules/python-fullykiosk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-fullykiosk/default.nix b/pkgs/development/python-modules/python-fullykiosk/default.nix
index 550ac6c999b2..b03efce07e69 100644
--- a/pkgs/development/python-modules/python-fullykiosk/default.nix
+++ b/pkgs/development/python-modules/python-fullykiosk/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-fullykiosk";
-  version = "0.0.16";
+  version = "0.0.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cgarwood";
     repo = "python-fullykiosk";
     tag = finalAttrs.version;
-    hash = "sha256-7agAI+Kp7ApMQ7qYgVPa32yjkkrbgZNWNkNEpyR0ALw=";
+    hash = "sha256-shqqBZvJH443RZMbDIyAcIR+XIPdKZN1fhWDw6Zr5m4=";
   };
 
   build-system = [ setuptools ];
