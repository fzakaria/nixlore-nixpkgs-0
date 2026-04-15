From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.iocsearcher: 2.5.7 -> 2.7.2
Date: Wed, 15 Apr 2026 07:51:30 +0000
Message-ID: <510213.patch.29febf3a0529@nixpkgs.nixlore.dev>
In-Reply-To: <510213@nixpkgs.nixlore.dev>
References: <510213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510213/commits/29febf3a052921dba7ccb4f14472fd7818b8c37e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/malicialab/iocsearcher/releases/tag/v2.7.2
---
 pkgs/development/python-modules/iocsearcher/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iocsearcher/default.nix b/pkgs/development/python-modules/iocsearcher/default.nix
index 42cc79000e17..059ca673e773 100644
--- a/pkgs/development/python-modules/iocsearcher/default.nix
+++ b/pkgs/development/python-modules/iocsearcher/default.nix
@@ -17,18 +17,19 @@
   python-magic,
   readabilipy,
   setuptools,
+  solders,
 }:
 
 buildPythonPackage rec {
   pname = "iocsearcher";
-  version = "2.5.7";
+  version = "2.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "malicialab";
     repo = "iocsearcher";
     tag = "v${version}";
-    hash = "sha256-qykPMtdGjys6d1cdP6cM/lmtU5WR/jk9tc9g+8uc31E=";
+    hash = "sha256-XoBb3V/2ZMrGV+i0abt7+/xEFqv6f0y99scaw8aav04=";
   };
 
   build-system = [ setuptools ];
@@ -48,6 +49,7 @@ buildPythonPackage rec {
     phonenumbers
     python-magic
     readabilipy
+    solders
   ]
   ++ eth-hash.optional-dependencies.pycryptodome;
 
