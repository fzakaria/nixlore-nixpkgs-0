From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.developer-disk-image: 0.3.0 -> 0.3.1
Date: Fri, 20 Nov 2026 01:34:57 +0000
Message-ID: <590696.patch.3645e4c6e764@nixpkgs.nixlore.dev>
In-Reply-To: <590696@nixpkgs.nixlore.dev>
References: <590696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590696/commits/3645e4c6e764ba4b5e2ea09fea9965e2f1040648
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/developer-disk-image/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/developer-disk-image/default.nix b/pkgs/development/python-modules/developer-disk-image/default.nix
index 431939b240d4..b56d681c9306 100644
--- a/pkgs/development/python-modules/developer-disk-image/default.nix
+++ b/pkgs/development/python-modules/developer-disk-image/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "developer-disk-image";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   # GitHub archive is way too large
   src = fetchPypi {
     pname = "developer_disk_image";
     inherit (finalAttrs) version;
-    hash = "sha256-H7mEHcxc+B5pe24KnBSQnAWcGJPWdbODmKkcCMt7qLw=";
+    hash = "sha256-+tBWCdJ/qRiVBzK0laPVTEmjw/0UhdDzaGWPKXVIZ7M=";
   };
 
   build-system = [
