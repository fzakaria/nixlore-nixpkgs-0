From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apkinspector: 1.3.7 -> 1.4.0
Date: Thu, 10 Dec 2026 08:01:04 +0000
Message-ID: <600220.patch.962c1bb67588@nixpkgs.nixlore.dev>
In-Reply-To: <600220@nixpkgs.nixlore.dev>
References: <600220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600220/commits/962c1bb67588aff2345bbe44568fc0084c2f8e7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erev0s/apkInspector/compare/v1.3.7...v1.4.0

Changelog: https://github.com/erev0s/apkInspector/releases/tag/v1.4.0
---
 pkgs/development/python-modules/apkinspector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apkinspector/default.nix b/pkgs/development/python-modules/apkinspector/default.nix
index f8dfddf49c68..954dbee787fe 100644
--- a/pkgs/development/python-modules/apkinspector/default.nix
+++ b/pkgs/development/python-modules/apkinspector/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "apkinspector";
-  version = "1.3.7";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erev0s";
     repo = "apkInspector";
     tag = "v${version}";
-    hash = "sha256-6efXoiyjTEzadZ5aut4lFbjth03Uyw8REIYQYjvWS/c=";
+    hash = "sha256-v9r3RGs5IbinhDD/qq5869SJ2P6PS4aguD56xw9vQ3s=";
   };
 
   build-system = [ poetry-core ];
