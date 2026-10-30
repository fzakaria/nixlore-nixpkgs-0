From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.fastai: 2.8.8 -> 2.8.12
Date: Fri, 30 Oct 2026 09:01:56 +0000
Message-ID: <580874.patch.de9835f11388@nixpkgs.nixlore.dev>
In-Reply-To: <580874@nixpkgs.nixlore.dev>
References: <580874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580874/commits/de9835f113889a21f8031c2cbd153af65212c6b8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fastai/fastai/blob/2.8.12/CHANGELOG.md
---
 pkgs/development/python-modules/fastai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
index b5e510ab83fc..2b0a59fc5371 100644
--- a/pkgs/development/python-modules/fastai/default.nix
+++ b/pkgs/development/python-modules/fastai/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastai";
-  version = "2.8.8";
+  version = "2.8.12";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
     owner = "fastai";
     repo = "fastai";
     tag = finalAttrs.version;
-    hash = "sha256-VqcJ33gVv3Nvau88ow8hg468slnmhKCy5EV3X2aL5lM=";
+    hash = "sha256-VTyBBU3yCW08VxJbKASo0vwTudj/g81FwiOVqplaqqw=";
   };
 
   build-system = [
