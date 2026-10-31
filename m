From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyelectra: 1.2.9 -> 1.2.14
Date: Sat, 31 Oct 2026 13:47:55 +0000
Message-ID: <581410.patch.518401eb95cd@nixpkgs.nixlore.dev>
In-Reply-To: <581410@nixpkgs.nixlore.dev>
References: <581410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581410/commits/518401eb95cd21ddf8f729e8a5f906488174f542
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jafar-atili/pyelectra/compare/1.2.9...1.2.14

Changelog: https://github.com/jafar-atili/pyElectra/releases/tag/1.2.14
---
 pkgs/development/python-modules/pyelectra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyelectra/default.nix b/pkgs/development/python-modules/pyelectra/default.nix
index 55967627338e..2e6f74509278 100644
--- a/pkgs/development/python-modules/pyelectra/default.nix
+++ b/pkgs/development/python-modules/pyelectra/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyelectra";
-  version = "1.2.9";
+  version = "1.2.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jafar-atili";
     repo = "pyelectra";
     tag = version;
-    hash = "sha256-6Vv1Pd228qsutqY1ncrrwICEZTOe+75mDOAnLC9o65g=";
+    hash = "sha256-Z07v5sj+HkTNA7DIHRBeYjJgSUy2k3R+3bbBFW9RrOE=";
   };
 
   build-system = [ setuptools ];
