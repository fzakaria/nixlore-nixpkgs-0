From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rospkg: 1.6.0 -> 1.6.1
Date: Wed, 24 Dec 2025 16:26:05 +0000
Message-ID: <473883.patch.dc90274e2c28@nixpkgs.nixlore.dev>
In-Reply-To: <473883@nixpkgs.nixlore.dev>
References: <473883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473883/commits/dc90274e2c28c6d791b3895eaa4f0111aa43b6a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rospkg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
index 06c95ad2f8a8..00b89b41f05f 100644
--- a/pkgs/development/python-modules/rospkg/default.nix
+++ b/pkgs/development/python-modules/rospkg/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "rospkg";
-  version = "1.6.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ros-infrastructure";
     repo = "rospkg";
     tag = version;
-    hash = "sha256-6nfdY+p3P3iGuj+7Lo7ybsZ+1x104m7WzGgxr8dDDuw=";
+    hash = "sha256-YRBmL+aXQ/0rxivERja9ng+GqL8NQGmNYhKjMY7+6nc=";
   };
 
   build-system = [ setuptools ];
