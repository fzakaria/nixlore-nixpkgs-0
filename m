From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.flask-security: remove disabled
Date: Wed, 26 Nov 2025 09:24:47 +0000
Message-ID: <465197.patch.7e4a2e664f0a@nixpkgs.nixlore.dev>
In-Reply-To: <465197@nixpkgs.nixlore.dev>
References: <465197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465197/commits/7e4a2e664f0ae8c034ca02fe495571fa4333b0e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 935a4d91db44f444c8c17504716bf4116d3b2557)
---
 pkgs/development/python-modules/flask-security/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index befd5d161351..451b54e5b6a1 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   flit-core,
 
   # extras: babel
@@ -55,8 +54,6 @@ buildPythonPackage rec {
   version = "5.7.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-security";
