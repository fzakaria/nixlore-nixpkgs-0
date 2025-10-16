From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rosbags: 0.10.11 -> 0.11.0
Date: Thu, 16 Oct 2025 13:57:46 +0000
Message-ID: <452604.patch.9f7eadf7fd1b@nixpkgs.nixlore.dev>
In-Reply-To: <452604@nixpkgs.nixlore.dev>
References: <452604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452604/commits/9f7eadf7fd1bed8115d7f5819d18f603501408d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rosbags/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
index 7c2a97aeb49f..d6c533212ac6 100644
--- a/pkgs/development/python-modules/rosbags/default.nix
+++ b/pkgs/development/python-modules/rosbags/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "rosbags";
-  version = "0.10.11";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ternaris";
     repo = "rosbags";
     tag = "v${version}";
-    hash = "sha256-uHRmeHwNswZt5q+RSlzjqZiXhH6qYAkf8AufrRNbBtY=";
+    hash = "sha256-CSRJIGLhQwuaGatfWIbnYNdjUva+klBYPyDbjHfUNlM=";
   };
 
   build-system = [
