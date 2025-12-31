From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pynmeagps: remove disabled
Date: Wed, 31 Dec 2025 14:24:47 +0000
Message-ID: <475615.patch.8e4eecae5f2d@nixpkgs.nixlore.dev>
In-Reply-To: <475615@nixpkgs.nixlore.dev>
References: <475615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475615/commits/8e4eecae5f2d1473b72d337f5dcbd3c6f959f667
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the restriction for Python versions older than 3.10.
---
 pkgs/development/python-modules/pynmeagps/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pynmeagps/default.nix b/pkgs/development/python-modules/pynmeagps/default.nix
index 56db515f3409..4502d6e7dbd8 100644
--- a/pkgs/development/python-modules/pynmeagps/default.nix
+++ b/pkgs/development/python-modules/pynmeagps/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pytestCheckHook,
   pytest-cov-stub,
-  pythonOlder,
   setuptools,
 }:
 
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "1.0.57";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "semuconsulting";
     repo = "pynmeagps";
