From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.microsoft-kiota-http: remove disabled
Date: Tue, 30 Dec 2025 12:10:09 +0000
Message-ID: <475292.patch.edb8a2fad7fe@nixpkgs.nixlore.dev>
In-Reply-To: <475292@nixpkgs.nixlore.dev>
References: <475292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475292/commits/edb8a2fad7fe9a255a20689901cfd48d5eb6de1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed pythonOlder dependency check for version 3.9.
---
 .../python-modules/microsoft-kiota-http/default.nix            | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-http/default.nix b/pkgs/development/python-modules/microsoft-kiota-http/default.nix
index f76805595e25..38fe247a90b0 100644
--- a/pkgs/development/python-modules/microsoft-kiota-http/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-http/default.nix
@@ -10,7 +10,6 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   urllib3,
   gitUpdater,
 }:
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "1.9.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "kiota-python";
