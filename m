From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.google-cloud-datastore: remove disabled
Date: Sat, 20 Dec 2025 23:54:56 +0000
Message-ID: <472839.patch.32184dd73bfe@nixpkgs.nixlore.dev>
In-Reply-To: <472839@nixpkgs.nixlore.dev>
References: <472839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472839/commits/32184dd73bfef495423637b07c226c7afe4c5482
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-datastore/default.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-datastore/default.nix b/pkgs/development/python-modules/google-cloud-datastore/default.nix
index a54e3e3a157f..71644be67711 100644
--- a/pkgs/development/python-modules/google-cloud-datastore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-datastore/default.nix
@@ -11,7 +11,6 @@
   protobuf,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "2.23.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "google_cloud_datastore";
     inherit version;
