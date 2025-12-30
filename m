From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.microsoft-kiota-serialization-form: remove disabled
Date: Tue, 30 Dec 2025 23:20:11 +0000
Message-ID: <475436.patch.5ac00a3039d1@nixpkgs.nixlore.dev>
In-Reply-To: <475436@nixpkgs.nixlore.dev>
References: <475436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475436/commits/5ac00a3039d1339365ee19426df798cd3f22cf19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the dependency on pythonOlder for version 3.9.
---
 .../microsoft-kiota-serialization-form/default.nix             | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
index ce7b31c9dfdc..885d3b268bab 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
@@ -8,7 +8,6 @@
   pendulum,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   gitUpdater,
 }:
 
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "1.9.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "kiota-python";
