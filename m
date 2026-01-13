From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.roadrecon: relax marshmallow
Date: Tue, 13 Jan 2026 13:18:06 +0000
Message-ID: <479679.patch.dda090b11aa3@nixpkgs.nixlore.dev>
In-Reply-To: <479679@nixpkgs.nixlore.dev>
References: <479679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479679/commits/dda090b11aa33cce6bd584e7f884e65ea082482d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/roadrecon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/roadrecon/default.nix b/pkgs/development/python-modules/roadrecon/default.nix
index 4bbbf63be2ed..75c3da3bd630 100644
--- a/pkgs/development/python-modules/roadrecon/default.nix
+++ b/pkgs/development/python-modules/roadrecon/default.nix
@@ -25,7 +25,10 @@ buildPythonPackage rec {
     hash = "sha256-fvfwgUqVr74JdL3dteX0UXbALva3vWQWEpotk8QQAiI=";
   };
 
-  pythonRelaxDeps = [ "flask" ];
+  pythonRelaxDeps = [
+    "marshmallow"
+    "flask"
+  ];
 
   build-system = [ setuptools ];
 
