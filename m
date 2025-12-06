From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cwltool: unpin rdflib
Date: Sat, 06 Dec 2025 21:41:12 +0000
Message-ID: <468540.patch.00485ae772a4@nixpkgs.nixlore.dev>
In-Reply-To: <468540@nixpkgs.nixlore.dev>
References: <468540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468540/commits/00485ae772a48fd675a440774029c6a4dde98571
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwltool/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
index d70d708e2fc6..23d753af5074 100644
--- a/pkgs/by-name/cw/cwltool/package.nix
+++ b/pkgs/by-name/cw/cwltool/package.nix
@@ -60,7 +60,10 @@ python3Packages.buildPythonApplication rec {
     pytestCheckHook
   ];
 
-  pythonRelaxDeps = [ "prov" ];
+  pythonRelaxDeps = [
+    "prov"
+    "rdflib"
+  ];
 
   disabledTests = [
     "test_content_types"
