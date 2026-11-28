From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xknxproject: 3.10.0 -> 3.12.0
Date: Sat, 28 Nov 2026 08:23:59 +0000
Message-ID: <594493.patch.a4cf8ed15814@nixpkgs.nixlore.dev>
In-Reply-To: <594493@nixpkgs.nixlore.dev>
References: <594493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594493/commits/a4cf8ed15814643ade3374aa25811c9525067875
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XKNX/xknxproject/compare/3.10.0...3.12.0

Changelog: https://github.com/XKNX/xknxproject/releases/tag/3.12.0
---
 pkgs/development/python-modules/xknxproject/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xknxproject/default.nix b/pkgs/development/python-modules/xknxproject/default.nix
index 8bd770b77c18..8e3d82135549 100644
--- a/pkgs/development/python-modules/xknxproject/default.nix
+++ b/pkgs/development/python-modules/xknxproject/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "xknxproject";
-  version = "3.10.0";
+  version = "3.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XKNX";
     repo = "xknxproject";
     tag = version;
-    hash = "sha256-WVSJcgOtu8z39jY3KSsDgItlQPQKPfpptiIKO2UX8go=";
+    hash = "sha256-tAWms9ZJs5t37YoJQcycQ2R++06Q0Qc3fZYBOAfOlik=";
   };
 
   build-system = [ setuptools ];
