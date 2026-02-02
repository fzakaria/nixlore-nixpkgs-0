From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymatting: 1.1.13 -> 1.1.15
Date: Mon, 02 Feb 2026 10:20:22 +0000
Message-ID: <486223.patch.2d32cc308ff7@nixpkgs.nixlore.dev>
In-Reply-To: <486223@nixpkgs.nixlore.dev>
References: <486223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486223/commits/2d32cc308ff7b98f4eff169e618027ba2ac9accc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymatting/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymatting/default.nix b/pkgs/development/python-modules/pymatting/default.nix
index 354170c10bd0..6daa3f4950c3 100644
--- a/pkgs/development/python-modules/pymatting/default.nix
+++ b/pkgs/development/python-modules/pymatting/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pymatting";
-  version = "1.1.13";
+  version = "1.1.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymatting";
     repo = "pymatting";
     tag = "v${version}";
-    hash = "sha256-AzdhRZgcT+gfLPZYKJLQUW7uLyXoRy6SP2raHWd9XUY=";
+    hash = "sha256-rcatlQE+YgppY//ZgGY9jO5KI0ED30fLlqW9N+xRNqk=";
   };
 
   build-system = [ setuptools ];
