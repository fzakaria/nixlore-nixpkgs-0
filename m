From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.visionpluspython: 1.0.2 -> 1.1.0
Date: Sun, 03 May 2026 16:26:37 +0000
Message-ID: <516150.patch.36e8173ecf9c@nixpkgs.nixlore.dev>
In-Reply-To: <516150@nixpkgs.nixlore.dev>
References: <516150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516150/commits/36e8173ecf9cddd516716685a6150176012bee61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/visionpluspython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/visionpluspython/default.nix b/pkgs/development/python-modules/visionpluspython/default.nix
index f897598459f3..79e00d7ce92c 100644
--- a/pkgs/development/python-modules/visionpluspython/default.nix
+++ b/pkgs/development/python-modules/visionpluspython/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "visionpluspython";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9tHjRWMVxi1diPlKGPXLRgi5rkuAXskStUBIqfO0oh4=";
+    hash = "sha256-y+aLrkn3Uw18MWQvXvThxuzW51PCgEs/IJksTQkNeMs=";
   };
 
   build-system = [ setuptools ];
