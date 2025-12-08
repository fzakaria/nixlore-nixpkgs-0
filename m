From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.rq: 2.4.1 -> 2.6.1
Date: Mon, 08 Dec 2025 00:11:52 +0000
Message-ID: <468833.patch.6d2cd6c5beee@nixpkgs.nixlore.dev>
In-Reply-To: <468833@nixpkgs.nixlore.dev>
References: <468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468833/commits/6d2cd6c5beee234a7a6ab6dcceff5b5860eb26b7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rq/rq/releases/tag/v2.5
https://github.com/rq/rq/releases/tag/v2.6
https://github.com/rq/rq/releases/tag/v2.6.1
---
 pkgs/development/python-modules/rq/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index f4af7b1be9d4..2183e41fef23 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -9,6 +9,7 @@
 
   # dependencies
   click,
+  croniter,
   redis,
 
   # tests
@@ -21,20 +22,21 @@
 
 buildPythonPackage rec {
   pname = "rq";
-  version = "2.4.1";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rq";
     repo = "rq";
     tag = "v${version}";
-    hash = "sha256-CtxirZg6WNQpTMoXQRvB8i/KB3r58WlKh+wjBvyVMMs=";
+    hash = "sha256-4+zP3pOiZ+r/dt9F2NyxgJsyGPIHgj9XokuPxlWyS1g=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
     click
+    croniter
     redis
   ];
 
