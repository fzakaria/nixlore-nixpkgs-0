From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.developer-disk-image: 0.2.0 -> 0.3.0
Date: Sun, 16 Aug 2026 16:30:02 +0000
Message-ID: <553369.patch.aee6c17f3ace@nixpkgs.nixlore.dev>
In-Reply-To: <553369@nixpkgs.nixlore.dev>
References: <553369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553369/commits/aee6c17f3ace9a75c541b9bc2357f78e86ee8cd8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/doronz88/DeveloperDiskImage/releases/tag/v0.3.0
---
 .../python-modules/developer-disk-image/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/developer-disk-image/default.nix b/pkgs/development/python-modules/developer-disk-image/default.nix
index c9fb5931e337..754b09b3ff71 100644
--- a/pkgs/development/python-modules/developer-disk-image/default.nix
+++ b/pkgs/development/python-modules/developer-disk-image/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "developer-disk-image";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   # GitHub archive is way too large
   src = fetchPypi {
     pname = "developer_disk_image";
     inherit version;
-    hash = "sha256-21aLIuwznYtWsprptCAjDq4yL+ab50zZn9Dv+w7y4o8=";
+    hash = "sha256-H7mEHcxc+B5pe24KnBSQnAWcGJPWdbODmKkcCMt7qLw=";
   };
 
   build-system = [
