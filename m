From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rospkg: 1.6.1 -> 1.6.3
Date: Sun, 13 Sep 2026 01:17:16 +0000
Message-ID: <562731.patch.6d77beb1eb91@nixpkgs.nixlore.dev>
In-Reply-To: <562731@nixpkgs.nixlore.dev>
References: <562731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562731/commits/6d77beb1eb91609478a19fc42df6a89e5b674f66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rospkg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
index 00b89b41f05f..ac73f08d1157 100644
--- a/pkgs/development/python-modules/rospkg/default.nix
+++ b/pkgs/development/python-modules/rospkg/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "rospkg";
-  version = "1.6.1";
+  version = "1.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ros-infrastructure";
     repo = "rospkg";
     tag = version;
-    hash = "sha256-YRBmL+aXQ/0rxivERja9ng+GqL8NQGmNYhKjMY7+6nc=";
+    hash = "sha256-I6LiqL/eyM8HnSL4VZ5MfhOipV3Tu/ioCrQNziorksI=";
   };
 
   build-system = [ setuptools ];
