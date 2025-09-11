From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pymodbus: 3.11.1 -> 3.11.2
Date: Thu, 11 Sep 2025 21:06:32 +0000
Message-ID: <442189.patch.afcb5f21bb7f@nixpkgs.nixlore.dev>
In-Reply-To: <442189@nixpkgs.nixlore.dev>
References: <442189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442189/commits/afcb5f21bb7f6ad1b1365eebb57292113e3d2a84
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymodbus-dev/pymodbus/compare/v3.11.1...v3.11.2

Changelog: https://github.com/pymodbus-dev/pymodbus/releases/tag/v3.11.2
---
 pkgs/development/python-modules/pymodbus/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymodbus/default.nix b/pkgs/development/python-modules/pymodbus/default.nix
index bce7b5e39e06..0214eae7ddc0 100644
--- a/pkgs/development/python-modules/pymodbus/default.nix
+++ b/pkgs/development/python-modules/pymodbus/default.nix
@@ -21,16 +21,18 @@
 
 buildPythonPackage rec {
   pname = "pymodbus";
-  version = "3.11.1";
+  version = "3.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymodbus-dev";
     repo = "pymodbus";
     tag = "v${version}";
-    hash = "sha256-wanWE0FDaTtIR2V5pjd7Vffp2C8qGYMyMrdG6pHFspo=";
+    hash = "sha256-xfulpF6NrHM+qJZSlTW4Wb0GqYXQytepyB6bjy2eI9Y=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   build-system = [ setuptools ];
 
   optional-dependencies = {
