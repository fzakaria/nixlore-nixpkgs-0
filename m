From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] above: 2.8 -> 2.8.1
Date: Mon, 26 Jan 2026 11:28:28 +0000
Message-ID: <483948.patch.25c48b6dd605@nixpkgs.nixlore.dev>
In-Reply-To: <483948@nixpkgs.nixlore.dev>
References: <483948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483948/commits/25c48b6dd605a6fd020563f02f0962d85318e4c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/casterbyte/Above/releases/tag/v2.8.1
---
 pkgs/by-name/ab/above/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ab/above/package.nix b/pkgs/by-name/ab/above/package.nix
index 8f3365d4068f..b9c0a6ceca69 100644
--- a/pkgs/by-name/ab/above/package.nix
+++ b/pkgs/by-name/ab/above/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "above";
-  version = "2.8";
+  version = "2.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "casterbyte";
     repo = "Above";
     tag = "v${version}";
-    hash = "sha256-kG+eaTT72jmeC9R9IKwfd/+9oLAzHLJoKfFJhJDJzDM=";
+    hash = "sha256-wyXWGfthzJeHZoJe4OKe9k2BIwLae/aOUtiJpT4SfHw=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -23,10 +23,6 @@ python3.pkgs.buildPythonApplication rec {
     scapy
   ];
 
-  postFixup = ''
-    mv $out/bin/above.py $out/bin/$pname
-  '';
-
   # Project has no tests
   doCheck = false;
 
