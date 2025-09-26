From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nanobind: 2.8.0 -> 2.9.2
Date: Fri, 26 Sep 2025 09:04:51 +0000
Message-ID: <446279.patch.0fe1419f4e5a@nixpkgs.nixlore.dev>
In-Reply-To: <446279@nixpkgs.nixlore.dev>
References: <446279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446279/commits/0fe1419f4e5a53b482f4cc107cfca87350c58dd7
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nanobind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index 3511ec93eafb..3537e9f99356 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -26,7 +26,7 @@
 }:
 buildPythonPackage rec {
   pname = "nanobind";
-  version = "2.8.0";
+  version = "2.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     repo = "nanobind";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-GGYnyO8eILYNu7va2tMB0QJkBCRDMIfRQO4a9geV49Y=";
+    hash = "sha256-cC+sf2FUm1jdGMRdDoaQK8rjUVkWjn/53c1HQ5gsUWs=";
   };
 
   build-system = [
