From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.myuplink: 0.7.0 -> 0.8.0
Date: Sat, 28 Nov 2026 09:04:46 +0000
Message-ID: <594511.patch.e8cb0eb08f85@nixpkgs.nixlore.dev>
In-Reply-To: <594511@nixpkgs.nixlore.dev>
References: <594511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594511/commits/e8cb0eb08f85fc01b92edff8d4c62de990c8c4bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pajzo/myuplink/compare/0.7.0...0.8.0

Changelog: https://github.com/pajzo/myuplink/releases/tag/0.8.0
---
 pkgs/development/python-modules/myuplink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/myuplink/default.nix b/pkgs/development/python-modules/myuplink/default.nix
index 09b61b485fae..dd5a77c22d04 100644
--- a/pkgs/development/python-modules/myuplink/default.nix
+++ b/pkgs/development/python-modules/myuplink/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "myuplink";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pajzo";
     repo = "myuplink";
     tag = version;
-    hash = "sha256-r06aap8FiRslRRgKKSH7vNzpoVn6rX8ZR0oQ0D68xDo=";
+    hash = "sha256-/9gKaNvb8U15hGo1sar13dnJOgxQ2/Zd+uMcQnG2uC8=";
   };
 
   postPatch = ''
