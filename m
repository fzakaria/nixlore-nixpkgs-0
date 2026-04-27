From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.approvaltests: 17.4.1 -> 18.0.1
Date: Mon, 27 Apr 2026 13:59:37 +0000
Message-ID: <514037.patch.25293bac781e@nixpkgs.nixlore.dev>
In-Reply-To: <514037@nixpkgs.nixlore.dev>
References: <514037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514037/commits/25293bac781ea28f1ef30840c399dc485542fbf3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/approvals/ApprovalTests.Python/compare/v17.4.1...v18.0.1

Changelog: https://github.com/approvals/ApprovalTests.Python/releases/tag/v18.0.1
---
 pkgs/development/python-modules/approvaltests/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/approvaltests/default.nix b/pkgs/development/python-modules/approvaltests/default.nix
index efa2eff09e36..5c91f2217155 100644
--- a/pkgs/development/python-modules/approvaltests/default.nix
+++ b/pkgs/development/python-modules/approvaltests/default.nix
@@ -20,18 +20,18 @@
 
 buildPythonPackage rec {
   pname = "approvaltests";
-  version = "17.4.1";
+  version = "18.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "approvals";
     repo = "ApprovalTests.Python";
     tag = "v${version}";
-    hash = "sha256-8JOd1JRwJS+y5Eh/an0RrGtwBZMPW/ziGTRd1H9Sveo=";
+    hash = "sha256-2lz3TMI4/QoNVfnZga5Ro9rheixFpVJfNbvVLy0lnLA=";
   };
 
   postPatch = ''
-    test -f setup.py || mv setup/setup.publish.py setup.py
+    test -f setup.py || mv setup/setup.approvaltests.py setup.py
 
     patchShebangs internal_documentation/scripts
   '';
