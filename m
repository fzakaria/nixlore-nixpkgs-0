From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iocsearcher: 2.7.2 -> 2.8.3
Date: Tue, 19 May 2026 20:51:33 +0000
Message-ID: <522060.patch.2e03c33322f8@nixpkgs.nixlore.dev>
In-Reply-To: <522060@nixpkgs.nixlore.dev>
References: <522060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522060/commits/2e03c33322f86f70e72d133ca976a3a63dd8ff94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/malicialab/iocsearcher/compare/v2.7.2...v2.8.3

Changelog: https://github.com/malicialab/iocsearcher/releases/tag/v2.8.3
---
 pkgs/development/python-modules/iocsearcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iocsearcher/default.nix b/pkgs/development/python-modules/iocsearcher/default.nix
index 059ca673e773..8920637b2677 100644
--- a/pkgs/development/python-modules/iocsearcher/default.nix
+++ b/pkgs/development/python-modules/iocsearcher/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "iocsearcher";
-  version = "2.7.2";
+  version = "2.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "malicialab";
     repo = "iocsearcher";
     tag = "v${version}";
-    hash = "sha256-XoBb3V/2ZMrGV+i0abt7+/xEFqv6f0y99scaw8aav04=";
+    hash = "sha256-jNITY4X6ywlkjzS5Udpd46JG7PoycXyy0uJ7+UqjuF4=";
   };
 
   build-system = [ setuptools ];
