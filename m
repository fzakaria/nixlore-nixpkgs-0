From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.requests-unixsocket2: 1.0.0 -> 1.0.1
Date: Sun, 28 Sep 2025 00:36:56 +0000
Message-ID: <446802.patch.2cf65cfb6d6b@nixpkgs.nixlore.dev>
In-Reply-To: <446802@nixpkgs.nixlore.dev>
References: <446802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446802/commits/2cf65cfb6d6bd753d97dcf297d7b1e079085794b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/thelabnyc/requests-unixsocket2/-/blob/v1.0.1/CHANGELOG.md
---
 .../python-modules/requests-unixsocket2/default.nix    | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/requests-unixsocket2/default.nix b/pkgs/development/python-modules/requests-unixsocket2/default.nix
index de974d9af6c4..10b88d089c35 100644
--- a/pkgs/development/python-modules/requests-unixsocket2/default.nix
+++ b/pkgs/development/python-modules/requests-unixsocket2/default.nix
@@ -2,26 +2,26 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
-  requests,
-  poetry-core,
+  hatchling,
   pytestCheckHook,
+  requests,
   urllib3,
   waitress,
 }:
 
 buildPythonPackage rec {
   pname = "requests-unixsocket2";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "thelabnyc";
     repo = "requests-unixsocket2";
     tag = "v${version}";
-    hash = "sha256-HD68YczUy7bexm3Rrh0OfgOux3ItSYQB9lj68p7WtnU=";
+    hash = "sha256-KgPIecKQibB5ZH+itw3OM9heSE3uDuodNS1R9dRkaHE=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     requests
