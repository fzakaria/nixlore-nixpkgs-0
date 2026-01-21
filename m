From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.tox: 4.32.0 -> 4.34.1
Date: Wed, 21 Jan 2026 17:42:43 +0000
Message-ID: <482364.patch.02132e6ba4aa@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/02132e6ba4aad9f2d0d5ebec6f071aaf379d76c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tox-dev/tox/releases/tag/4.34.1

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/tox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tox/default.nix b/pkgs/development/python-modules/tox/default.nix
index 8d14f48a2268..78372feda816 100644
--- a/pkgs/development/python-modules/tox/default.nix
+++ b/pkgs/development/python-modules/tox/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "tox";
-  version = "4.32.0";
+  version = "4.34.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "tox";
     tag = version;
-    hash = "sha256-n2tKjT0t8bm6iatukKKcGw0PC+5EJrQEABMIAumRaqE=";
+    hash = "sha256-pfftPTY7n47tCQFGCZRwsq0vCWZUeukFZO99gj5mTeo=";
   };
 
   build-system = [
