From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.pyyaml: 6.0.3 -> 6.0.4
Date: Fri, 04 Dec 2026 11:45:02 +0000
Message-ID: <597473.patch.f9913389ab12@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/f9913389ab12ef4c16cf0a7f9e029d2f3197e519
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114502.LiBuIIl0V3pYWJcnMlHUoJcq5lEyDiv0VdOGwrugz5w@z>

Diff: https://github.com/yaml/pyyaml/compare/6.0.3...6.0.4

Changelog: https://github.com/yaml/pyyaml/blob/refs/tags/6.0.4/CHANGES
(cherry picked from commit 332ac8eaba5117435cf186976ae6723db31ea4ec)
---
 pkgs/development/python-modules/pyyaml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyyaml/default.nix b/pkgs/development/python-modules/pyyaml/default.nix
index e01e1eac095f..bbedc21c3a47 100644
--- a/pkgs/development/python-modules/pyyaml/default.nix
+++ b/pkgs/development/python-modules/pyyaml/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyyaml";
-  version = "6.0.3";
+  version = "6.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yaml";
     repo = "pyyaml";
     tag = version;
-    hash = "sha256-jUooIBp80cLxvdU/zLF0X8Yjrf0Yp9peYeiFjuV8AHA=";
+    hash = "sha256-7EKChsoRuDFyTlemqBNorX6IgoY4wD5n/4QzEMatL1o=";
   };
 
   build-system = [
