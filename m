From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.google-cloud-translate: remove disabled
Date: Sat, 25 Oct 2025 06:25:39 +0000
Message-ID: <455466.patch.a5df7f369e35@nixpkgs.nixlore.dev>
In-Reply-To: <455466@nixpkgs.nixlore.dev>
References: <455466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455466/commits/a5df7f369e35750cc8f7c12529805036c765a9fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-translate/default.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-translate/default.nix b/pkgs/development/python-modules/google-cloud-translate/default.nix
index fa7e505a8d16..c0914efd7b3c 100644
--- a/pkgs/development/python-modules/google-cloud-translate/default.nix
+++ b/pkgs/development/python-modules/google-cloud-translate/default.nix
@@ -11,7 +11,6 @@
   protobuf,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "3.22.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "google_cloud_translate";
     inherit version;
