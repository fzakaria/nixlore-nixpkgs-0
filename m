From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.arc4: 0.4.0 -> 0.5.0
Date: Wed, 08 Apr 2026 10:14:47 +0000
Message-ID: <507843.patch.a1ce422efbb9@nixpkgs.nixlore.dev>
In-Reply-To: <507843@nixpkgs.nixlore.dev>
References: <507843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507843/commits/a1ce422efbb98b5a67e265a13c7f496b1d3dbe18
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/manicmaniac/arc4/compare/0.4.0...0.5.0
---
 pkgs/development/python-modules/arc4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arc4/default.nix b/pkgs/development/python-modules/arc4/default.nix
index 1ddd94fce649..dbeec5c0df60 100644
--- a/pkgs/development/python-modules/arc4/default.nix
+++ b/pkgs/development/python-modules/arc4/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "arc4";
-  version = "0.4.0";
+  version = "0.5.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "manicmaniac";
     repo = "arc4";
     rev = version;
-    hash = "sha256-DlZIygf5v3ZNY2XFmrKOA15ccMo3Rv0kf6hZJ0CskeQ=";
+    hash = "sha256-kEgyZQmVdOmD/KkmEKxgZb9Hj0jGJswCJI7Np5TI1K4=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
