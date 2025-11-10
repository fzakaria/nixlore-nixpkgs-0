From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sectools: 1.5.0 -> 1.5.1
Date: Mon, 10 Nov 2025 10:29:54 +0000
Message-ID: <460306.patch.8092c4c261c8@nixpkgs.nixlore.dev>
In-Reply-To: <460306@nixpkgs.nixlore.dev>
References: <460306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460306/commits/8092c4c261c8dacef503de398c2af6d9e627afb6
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sectools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sectools/default.nix b/pkgs/development/python-modules/sectools/default.nix
index 3793ccd6912f..b2d2d2ee5dc8 100644
--- a/pkgs/development/python-modules/sectools/default.nix
+++ b/pkgs/development/python-modules/sectools/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "sectools";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "p0dalirius";
     repo = "sectools";
     tag = version;
-    hash = "sha256-P0ixL6zdEcvL7KKbr1LcJyd8mqPZrwklspJmZ/KokEA=";
+    hash = "sha256-iZV7FFfzvirHj4Q2HZQPQTcMIQ7mpc4zQYWAnFwf+q8=";
   };
 
   build-system = [ setuptools ];
