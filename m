From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uv-dynamic-versioning: 0.8.2 -> 0.11.0
Date: Wed, 27 Aug 2025 22:56:37 +0000
Message-ID: <437701.patch.0bf66c63af5a@nixpkgs.nixlore.dev>
In-Reply-To: <437701@nixpkgs.nixlore.dev>
References: <437701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437701/commits/0bf66c63af5aab5f0ed357d331184afea469dabd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uv-dynamic-versioning/default.nix   | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
index 32bb64e8b834..d76baa765f01 100644
--- a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
@@ -8,10 +8,7 @@
 
   # dependencies
   dunamai,
-  eval-type-backport,
   jinja2,
-  pydantic,
-  returns,
   tomlkit,
 
   # tests
@@ -22,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "uv-dynamic-versioning";
-  version = "0.8.2";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -31,7 +28,7 @@ buildPythonPackage rec {
     tag = "v${version}";
     # Tests perform mock operations on the local repo
     leaveDotGit = true;
-    hash = "sha256-iIWghJXhs0IblO7Kgfe6lEc0F/KYF1c8/TN5tkIvXa0=";
+    hash = "sha256-AH0ZGZYmsVub/1Vqmedgop6QRNSNOnMh5ALkBqwepUw=";
   };
 
   build-system = [
@@ -40,11 +37,8 @@ buildPythonPackage rec {
 
   dependencies = [
     dunamai
-    eval-type-backport
     hatchling
     jinja2
-    pydantic
-    returns
     tomlkit
   ];
 
