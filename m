From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywiim: 2.3.11 -> 2.3.16
Date: Wed, 28 Oct 2026 19:27:43 +0000
Message-ID: <580207.patch.ee8cf1c1ca47@nixpkgs.nixlore.dev>
In-Reply-To: <580207@nixpkgs.nixlore.dev>
References: <580207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580207/commits/ee8cf1c1ca47a80cbf26715b3266a8d610de08d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywiim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywiim/default.nix b/pkgs/development/python-modules/pywiim/default.nix
index 0fef03a2768e..239423cc5480 100644
--- a/pkgs/development/python-modules/pywiim/default.nix
+++ b/pkgs/development/python-modules/pywiim/default.nix
@@ -23,14 +23,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pywiim";
-  version = "2.3.11";
+  version = "2.3.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjcumming";
     repo = "pywiim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r/YTr3bVUJTFzHSE2+t848+mmM1ceEaS5GE6QDuZ4OI=";
+    hash = "sha256-JYaXVGOnI/D+lVhRdsmIjm4j3oe/RbiQtL0Mrk0b31A=";
   };
 
   build-system = [
