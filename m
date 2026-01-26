From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pysmi: 1.6.2 -> 1.6.3
Date: Mon, 26 Jan 2026 12:15:51 +0000
Message-ID: <483972.patch.46d460361b9b@nixpkgs.nixlore.dev>
In-Reply-To: <483972@nixpkgs.nixlore.dev>
References: <483972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483972/commits/46d460361b9b0512a499cb2a2103af7d3bfdf5be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lextudio/pysmi/compare/v1.6.2...v1.6.3

Changelog: https://github.com/lextudio/pysmi/blob/v1.6.3/CHANGES.rst
---
 pkgs/development/python-modules/pysmi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmi/default.nix b/pkgs/development/python-modules/pysmi/default.nix
index 04c8008787f6..096e0f5f81ad 100644
--- a/pkgs/development/python-modules/pysmi/default.nix
+++ b/pkgs/development/python-modules/pysmi/default.nix
@@ -12,7 +12,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.6.2";
+  version = "1.6.3";
   pname = "pysmi";
   pyproject = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "lextudio";
     repo = "pysmi";
     tag = "v${version}";
-    hash = "sha256-GyG3J6qntEIszXrm1t623+x1cYbhJLbTEQl6N2h2LA0=";
+    hash = "sha256-TpDrsBGym07JPIcnytyWI7Ebx9RR+7Ia36zOzWMWqPM=";
   };
 
   build-system = [ flit-core ];
