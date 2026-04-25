From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.reno: fix build
Date: Sat, 25 Apr 2026 20:56:24 +0000
Message-ID: <513469.patch.35e31c986d3c@nixpkgs.nixlore.dev>
In-Reply-To: <513469@nixpkgs.nixlore.dev>
References: <513469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513469/commits/35e31c986d3cffcc1dd7a3dcad8460327c95c911
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reno/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reno/default.nix b/pkgs/development/python-modules/reno/default.nix
index e778d3576402..3b9d471bfcc9 100644
--- a/pkgs/development/python-modules/reno/default.nix
+++ b/pkgs/development/python-modules/reno/default.nix
@@ -1,5 +1,5 @@
 {
-  buildPythonApplication,
+  buildPythonPackage,
   dulwich,
   docutils,
   lib,
@@ -15,7 +15,7 @@
   testscenarios,
 }:
 
-buildPythonApplication rec {
+buildPythonPackage rec {
   pname = "reno";
   version = "4.1.0";
   pyproject = true;
