From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adafruit-pureio: 1.1.12 -> 1.1.13
Date: Tue, 24 Nov 2026 14:36:06 +0000
Message-ID: <592597.patch.c1522424794c@nixpkgs.nixlore.dev>
In-Reply-To: <592597@nixpkgs.nixlore.dev>
References: <592597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592597/commits/c1522424794c60c17ef1e81f76bf8c4984179578
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adafruit/Adafruit_Python_PureIO/compare/1.1.12...1.1.13

Changelog: https://github.com/adafruit/Adafruit_Python_PureIO/releases/tag/1.1.13
---
 pkgs/development/python-modules/adafruit-pureio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-pureio/default.nix b/pkgs/development/python-modules/adafruit-pureio/default.nix
index 33c08d4b6905..406abfa2de18 100644
--- a/pkgs/development/python-modules/adafruit-pureio/default.nix
+++ b/pkgs/development/python-modules/adafruit-pureio/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adafruit-pureio";
-  version = "1.1.12";
+  version = "1.1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "Adafruit_Python_PureIO";
     tag = finalAttrs.version;
-    hash = "sha256-yuDPQ30W8tU6kdruE3I0estRIoMU0RyXlowXsgP2r1I=";
+    hash = "sha256-eXms4hL7tVu8d/6/Gocx3zuwZIgcBhwgOebE/Kku+iM=";
   };
 
   build-system = [ setuptools-scm ];
