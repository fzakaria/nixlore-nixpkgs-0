From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymodbus: 3.12.1 -> 3.13.0
Date: Mon, 13 Apr 2026 20:42:01 +0000
Message-ID: <509721.patch.fa58f82a11fe@nixpkgs.nixlore.dev>
In-Reply-To: <509721@nixpkgs.nixlore.dev>
References: <509721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509721/commits/fa58f82a11fe7be91858c0c14cf61926d7105e8c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymodbus-dev/pymodbus/compare/v3.12.1...v3.13.0

Changelog: https://github.com/pymodbus-dev/pymodbus/releases/tag/v3.13.0
---
 pkgs/development/python-modules/pymodbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymodbus/default.nix b/pkgs/development/python-modules/pymodbus/default.nix
index 9837885ecb5f..60a557118ea2 100644
--- a/pkgs/development/python-modules/pymodbus/default.nix
+++ b/pkgs/development/python-modules/pymodbus/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymodbus";
-  version = "3.12.1";
+  version = "3.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymodbus-dev";
     repo = "pymodbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ISfAqZu6BSuXoISo8me7Z7BjvoEj6c2KgvuScjEiqd4=";
+    hash = "sha256-mJIm5jUF7r/5l3ePcS5jP1J2TMEDCuMwD2t9gpvTHzI=";
   };
 
   __darwinAllowLocalNetworking = true;
