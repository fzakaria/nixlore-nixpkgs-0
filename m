From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiopvapi: 3.4.1 -> 3.4.3
Date: Thu, 10 Dec 2026 08:01:49 +0000
Message-ID: <600222.patch.b9274ef270a2@nixpkgs.nixlore.dev>
In-Reply-To: <600222@nixpkgs.nixlore.dev>
References: <600222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600222/commits/b9274ef270a275329ff9fdbb7fc1aa42f364ce8f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sander76/aio-powerview-api/compare/v3.4.1...v3.4.3

Changelog: https://github.com/sander76/aio-powerview-api/releases/tag/v3.4.3
---
 pkgs/development/python-modules/aiopvapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopvapi/default.nix b/pkgs/development/python-modules/aiopvapi/default.nix
index be3f6189d4d9..6faafb965c90 100644
--- a/pkgs/development/python-modules/aiopvapi/default.nix
+++ b/pkgs/development/python-modules/aiopvapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiopvapi";
-  version = "3.4.1";
+  version = "3.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sander76";
     repo = "aio-powerview-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JXQTxHWMg/biWEQssk4KCIcTJ1JOG+UIRBI8xw4WfJ8=";
+    hash = "sha256-MnlT3hr0c1M/3QgvY3uKez3xgRCR4DdgNs+YDj5vaqQ=";
   };
 
   build-system = [ setuptools ];
