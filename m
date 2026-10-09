From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-fullykiosk: 0.0.15 -> 0.0.16
Date: Fri, 09 Oct 2026 05:57:39 +0000
Message-ID: <572015.patch.7f13f9919f49@nixpkgs.nixlore.dev>
In-Reply-To: <572015@nixpkgs.nixlore.dev>
References: <572015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572015/commits/7f13f9919f49ed470ed55b7750c85cc18a7d9be6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cgarwood/python-fullykiosk/compare/0.0.15...0.0.16

Changelog: https://github.com/cgarwood/python-fullykiosk/releases/tag/0.0.16
---
 pkgs/development/python-modules/python-fullykiosk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-fullykiosk/default.nix b/pkgs/development/python-modules/python-fullykiosk/default.nix
index f48618640c3d..3cb0136c88a9 100644
--- a/pkgs/development/python-modules/python-fullykiosk/default.nix
+++ b/pkgs/development/python-modules/python-fullykiosk/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "python-fullykiosk";
-  version = "0.0.15";
+  version = "0.0.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cgarwood";
     repo = "python-fullykiosk";
     tag = version;
-    hash = "sha256-t/o4yRIh/r6cocEJ7c9oOa/C7RE3ZltkpzsCKS/dJHY=";
+    hash = "sha256-7agAI+Kp7ApMQ7qYgVPa32yjkkrbgZNWNkNEpyR0ALw=";
   };
 
   build-system = [ setuptools ];
