From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.google-cloud-access-context-manager: remove disabled
Date: Fri, 17 Oct 2025 20:45:50 +0000
Message-ID: <453037.patch.f821be5b9760@nixpkgs.nixlore.dev>
In-Reply-To: <453037@nixpkgs.nixlore.dev>
References: <453037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453037/commits/f821be5b9760f43b6edb3b39425d824a5acec69e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-access-context-manager/default.nix            | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix b/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
index 6b7620f6d6be..1b01503d3622 100644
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
