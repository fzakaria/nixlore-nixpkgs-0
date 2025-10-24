From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.coinmetrics-api-client: remove disabled
Date: Fri, 24 Oct 2025 15:12:17 +0000
Message-ID: <455263.patch.31ab496e09e0@nixpkgs.nixlore.dev>
In-Reply-To: <455263@nixpkgs.nixlore.dev>
References: <455263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455263/commits/31ab496e09e0b5ff8230eb7135c6b688f4f94990
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed pythonOlder dependency and its version restriction.
---
 .../python-modules/coinmetrics-api-client/default.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
index 715f73172aa7..61380e80a8ff 100644
--- a/pkgs/development/python-modules/coinmetrics-api-client/default.nix
+++ b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
@@ -9,7 +9,6 @@
   pytest-mock,
   pytestCheckHook,
   python-dateutil,
-  pythonOlder,
   pyyaml,
   requests,
   tqdm,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "2025.10.21.15";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   __darwinAllowLocalNetworking = true;
 
   src = fetchPypi {
