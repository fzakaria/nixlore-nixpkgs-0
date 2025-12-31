From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.google-cloud-access-context-manager: remove disabledd
Date: Wed, 31 Dec 2025 10:03:12 +0000
Message-ID: <475541.patch.b31677d064db@nixpkgs.nixlore.dev>
In-Reply-To: <475541@nixpkgs.nixlore.dev>
References: <475541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475541/commits/b31677d064dbbf5009a73022f5786f1944a8abbe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-access-context-manager/default.nix            | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix b/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
index 45f2286c2a87..ba75fc5687c2 100644
--- a/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
+++ b/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   google-api-core,
-  pythonOlder,
   protobuf,
   setuptools,
 }:
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "google_cloud_access_context_manager";
     inherit version;
