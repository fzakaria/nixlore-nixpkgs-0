From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysnooz: 0.10.1 -> 0.11.0
Date: Thu, 05 Nov 2026 08:54:17 +0000
Message-ID: <583524.patch.bbb8d71774b8@nixpkgs.nixlore.dev>
In-Reply-To: <583524@nixpkgs.nixlore.dev>
References: <583524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583524/commits/bbb8d71774b83e1fbbd2023508808638cb911ddd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AustinBrunkhorst/pysnooz/compare/v0.10.1...v0.11.0

Changelog: https://github.com/AustinBrunkhorst/pysnooz/blob/v0.11.0/CHANGELOG.md
---
 pkgs/development/python-modules/pysnooz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysnooz/default.nix b/pkgs/development/python-modules/pysnooz/default.nix
index 95691a83f315..996d8e7f4b5a 100644
--- a/pkgs/development/python-modules/pysnooz/default.nix
+++ b/pkgs/development/python-modules/pysnooz/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pysnooz";
-  version = "0.10.1";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AustinBrunkhorst";
     repo = "pysnooz";
     tag = "v${version}";
-    hash = "sha256-5QaLmwVTYlbztGgRVSdGFTFExsxDj6wtihNNv+qk1X4=";
+    hash = "sha256-sJ2/miVwRH2ggnFi3tLp3trrNJNIiKx66fYJKyuWMx4=";
   };
 
   postPatch = ''
