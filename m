From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pynordpool: 0.3.2 -> 0.4.0
Date: Thu, 16 Apr 2026 15:36:53 +0000
Message-ID: <510635.patch.3f2390d70592@nixpkgs.nixlore.dev>
In-Reply-To: <510635@nixpkgs.nixlore.dev>
References: <510635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510635/commits/3f2390d7059215617c7cb8967cb3ce1d66ca2ad7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gjohansson-ST/pynordpool/compare/v0.3.2...v0.4.0

Changelog: https://github.com/gjohansson-ST/pynordpool/releases/tag/v0.4.0
---
 pkgs/development/python-modules/pynordpool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynordpool/default.nix b/pkgs/development/python-modules/pynordpool/default.nix
index e1899f3cb4dd..86faea892d5e 100644
--- a/pkgs/development/python-modules/pynordpool/default.nix
+++ b/pkgs/development/python-modules/pynordpool/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pynordpool";
-  version = "0.3.2";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gjohansson-ST";
     repo = "pynordpool";
     tag = "v${version}";
-    hash = "sha256-3yMVhdfjl2l56WzI+uRMUwFuYafSH3YfabYqKSK25Y4=";
+    hash = "sha256-HDbYrwQ4v5cqej5aUat0gVzaRpJz5jaFHjWUC98gacg=";
   };
 
   build-system = [ poetry-core ];
