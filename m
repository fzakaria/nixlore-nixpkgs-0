From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nutils: 9.1 -> 9.2
Date: Sat, 21 Mar 2026 15:03:51 +0000
Message-ID: <501964.patch.4365d2423639@nixpkgs.nixlore.dev>
In-Reply-To: <501964@nixpkgs.nixlore.dev>
References: <501964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501964/commits/4365d242363974c29b9f24611cceb8ee559301cf
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/evalf/nutils/releases/tag/v9.2
Diff: https://github.com/evalf/nutils/compare/v9.1...v9.2
---
 pkgs/development/python-modules/nutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nutils/default.nix b/pkgs/development/python-modules/nutils/default.nix
index d09efcba7390..67478567e2d4 100644
--- a/pkgs/development/python-modules/nutils/default.nix
+++ b/pkgs/development/python-modules/nutils/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "nutils";
-  version = "9.1";
+  version = "9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "evalf";
     repo = "nutils";
     tag = "v${version}";
-    hash = "sha256-NmWoRDYOfSweqUhw0KTdXubWgXmVr+odrs1dMLXdHEI=";
+    hash = "sha256-Q55nSs7SmB76vG8xJNaSu11vtSuWCXrNn0PRCkTWji4=";
   };
 
   build-system = [ flit-core ];
