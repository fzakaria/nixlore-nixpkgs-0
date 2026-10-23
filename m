From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adext: 0.4.7 -> 0.4.8
Date: Fri, 23 Oct 2026 16:08:51 +0000
Message-ID: <577932.patch.2fcb5cf2e384@nixpkgs.nixlore.dev>
In-Reply-To: <577932@nixpkgs.nixlore.dev>
References: <577932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577932/commits/2fcb5cf2e3844a4114cedb52f8ffb0d62c595df7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ajschmidt8/adext/compare/v0.4.7...v0.4.8

Changelog: https://github.com/ajschmidt8/adext/releases/tag/v0.4.8
---
 pkgs/development/python-modules/adext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adext/default.nix b/pkgs/development/python-modules/adext/default.nix
index 74dabfa07062..afbfa5317342 100644
--- a/pkgs/development/python-modules/adext/default.nix
+++ b/pkgs/development/python-modules/adext/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "adext";
-  version = "0.4.7";
+  version = "0.4.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ajschmidt8";
     repo = "adext";
     tag = "v${version}";
-    hash = "sha256-cZMA8/t24xk5b1At2LQWeDWuRfPcXBCXpl2T70YxZeA=";
+    hash = "sha256-2jhMlEMEVDY/LJPH+pr+hmPGq1ygth7DlBY26LqBX7w=";
   };
 
   build-system = [ setuptools-scm ];
