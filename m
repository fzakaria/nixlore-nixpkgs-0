From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tesla-fleet-api: 1.2.5 -> 1.2.7
Date: Sun, 14 Dec 2025 15:39:36 +0000
Message-ID: <470770.patch.a6bc76d559ac@nixpkgs.nixlore.dev>
In-Reply-To: <470770@nixpkgs.nixlore.dev>
References: <470770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470770/commits/a6bc76d559acc9e7dcfecab2ca8e871d8b4436e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Teslemetry/python-tesla-fleet-api/releases/tag/v1.2.7
---
 pkgs/development/python-modules/tesla-fleet-api/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-fleet-api/default.nix b/pkgs/development/python-modules/tesla-fleet-api/default.nix
index 411088cca34f..6d50e7e59922 100644
--- a/pkgs/development/python-modules/tesla-fleet-api/default.nix
+++ b/pkgs/development/python-modules/tesla-fleet-api/default.nix
@@ -10,18 +10,19 @@
   fetchFromGitHub,
   protobuf,
   setuptools,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "tesla-fleet-api";
-  version = "1.2.5";
+  version = "1.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "python-tesla-fleet-api";
     tag = "v${version}";
-    hash = "sha256-7Diq7xT8tPO4fXp7qsFXWtWExqm2vctoOtPvlCuWOKg=";
+    hash = "sha256-wZS/o795v5luHdSKBDnEgPeX8HQdN190UQspXJV/dQE=";
   };
 
   build-system = [ setuptools ];
@@ -34,6 +35,7 @@ buildPythonPackage rec {
     bleak-retry-connector
     cryptography
     protobuf
+    typing-extensions
   ];
 
   # Module has no tests
