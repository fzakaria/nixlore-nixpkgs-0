From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.aiobafi6: 0.10.0 -> 0.10.1
Date: Mon, 02 Feb 2026 01:32:06 +0000
Message-ID: <486116.patch.1d6da92fbce5@nixpkgs.nixlore.dev>
In-Reply-To: <486116@nixpkgs.nixlore.dev>
References: <486116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486116/commits/1d6da92fbce5075739bdea9b4ce12777d90f104d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jfroy/aiobafi6/compare/0.10.0...0.10.1

Changelog: https://github.com/jfroy/aiobafi6/releases/tag/0.10.1
---
 pkgs/development/python-modules/aiobafi6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiobafi6/default.nix b/pkgs/development/python-modules/aiobafi6/default.nix
index 5147224c97bd..7d8c18504577 100644
--- a/pkgs/development/python-modules/aiobafi6/default.nix
+++ b/pkgs/development/python-modules/aiobafi6/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "aiobafi6";
-  version = "0.10.0";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jfroy";
     repo = "aiobafi6";
     tag = version;
-    hash = "sha256-7NIpIRVs6PFPByrGfVDA6P7JTvXGrzbH/lOPdPfZH04=";
+    hash = "sha256-EXLMrZobSICAmWPREjx5D8boj/S/3AH5+lsWQlTCl1g=";
   };
 
   build-system = [ poetry-core ];
