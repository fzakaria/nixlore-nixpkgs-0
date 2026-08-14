From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.developer-disk-image: 0.2.0 -> 0.3.0
Date: Fri, 14 Aug 2026 07:37:36 +0000
Message-ID: <552572.patch.6ce4730f2c4c@nixpkgs.nixlore.dev>
In-Reply-To: <552572@nixpkgs.nixlore.dev>
References: <552572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552572/commits/6ce4730f2c4c24c5ff09baf8d7bdf2991436b6eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
