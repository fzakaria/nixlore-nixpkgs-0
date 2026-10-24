From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sqltrie: 0.11.2 -> 0.11.3
Date: Sat, 24 Oct 2026 19:51:42 +0000
Message-ID: <578471.patch.0c29d5e4370a@nixpkgs.nixlore.dev>
In-Reply-To: <578471@nixpkgs.nixlore.dev>
References: <578471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578471/commits/0c29d5e4370a166e25add534cc03f97d8e5a6a13
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iterative/sqltrie/compare/0.11.2...0.11.3

Changelog: https://github.com/iterative/sqltrie/releases/tag/0.11.3
---
 pkgs/development/python-modules/sqltrie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqltrie/default.nix b/pkgs/development/python-modules/sqltrie/default.nix
index 673fc70a1628..b551a7ec09f8 100644
--- a/pkgs/development/python-modules/sqltrie/default.nix
+++ b/pkgs/development/python-modules/sqltrie/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "sqltrie";
-  version = "0.11.2";
+  version = "0.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "sqltrie";
     tag = version;
-    hash = "sha256-D1vYXyh/i0wy7sttW117vsMbUlQJ/mq7rlxLMJWoki0=";
+    hash = "sha256-sBu82SDOBqlQLONYgQ4eCw6MVFsLIs5/LfevP4cUDTo=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
