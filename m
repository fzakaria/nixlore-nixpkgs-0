From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.webdriver-manager: 4.0.2 -> 4.1.1
Date: Wed, 27 May 2026 09:44:01 +0000
Message-ID: <524766.patch.0671b2b90b49@nixpkgs.nixlore.dev>
In-Reply-To: <524766@nixpkgs.nixlore.dev>
References: <524766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524766/commits/0671b2b90b49ae9d36bcb4731d841750b3b5e207
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SergeyPirogov/webdriver_manager/blob/4.1.1/CHANGELOG.md
---
 .../python-modules/webdriver-manager/default.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webdriver-manager/default.nix b/pkgs/development/python-modules/webdriver-manager/default.nix
index 284c31e74c26..d48f10d11a5f 100644
--- a/pkgs/development/python-modules/webdriver-manager/default.nix
+++ b/pkgs/development/python-modules/webdriver-manager/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   packaging,
   pybrowsers,
+  pytest-cov-stub,
   pytestCheckHook,
   python-dotenv,
   requests,
@@ -13,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "webdriver-manager";
-  version = "4.0.2";
+  version = "4.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SergeyPirogov";
     repo = "webdriver_manager";
     tag = "v${version}";
-    hash = "sha256-ZmrQa/2vPwYgSvY3ZUvilg4RizVXpu5hvJJBQVXkK8E=";
+    hash = "sha256-MqLM1mSfoirBaJYKkikNuS2XPWPTM2MQNgEwhtp+2ek=";
   };
 
   __darwinAllowLocalNetworking = true;
@@ -35,6 +36,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pybrowsers
+    pytest-cov-stub
     pytestCheckHook
     selenium
   ];
