From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aio-pika: 9.5.5 -> 9.5.6
Date: Tue, 09 Sep 2025 18:57:30 +0000
Message-ID: <441554.patch.05b494f95c5c@nixpkgs.nixlore.dev>
In-Reply-To: <441554@nixpkgs.nixlore.dev>
References: <441554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441554/commits/05b494f95c5c009f8dc99de06fe599b2441fec9a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mosquito/aio-pika/compare/9.5.5...9.5.6

Changelog: https://github.com/mosquito/aio-pika/blob/9.5.6/CHANGELOG.md
---
 pkgs/development/python-modules/aio-pika/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index 63858b74e239..17fbac0d4832 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -4,12 +4,10 @@
   aiormq,
   buildPythonPackage,
   docker,
-  exceptiongroup,
   fetchFromGitHub,
   pamqp,
   poetry-core,
   pytestCheckHook,
-  pythonOlder,
   shortuuid,
   testcontainers,
   wrapt,
@@ -18,23 +16,20 @@
 
 buildPythonPackage rec {
   pname = "aio-pika";
-  version = "9.5.5";
+  version = "9.5.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aio-pika";
     tag = version;
-    hash = "sha256-Gs01y1VRVgk5i4JI+fqtRo6mOyzBzHM/2hJPVenc+3g=";
+    hash = "sha256-VpZgAAAt9d0NxSgTGnyBg5fu5GcT3Tg0qOieX7KqmyM=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
     aiormq
-    exceptiongroup
     yarl
   ];
 
