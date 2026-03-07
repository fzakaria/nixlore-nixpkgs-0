From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ioctl-opt: 1.3 -> 1.3.1
Date: Sat, 07 Mar 2026 08:22:45 +0000
Message-ID: <497485.patch.b80d7d1f3bbb@nixpkgs.nixlore.dev>
In-Reply-To: <497485@nixpkgs.nixlore.dev>
References: <497485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497485/commits/b80d7d1f3bbb2d0a719f5c2d5f96254d56f4bfbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ioctl-opt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ioctl-opt/default.nix b/pkgs/development/python-modules/ioctl-opt/default.nix
index dfbb6caa7417..4ac0ecf0a8d4 100644
--- a/pkgs/development/python-modules/ioctl-opt/default.nix
+++ b/pkgs/development/python-modules/ioctl-opt/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "ioctl-opt";
-  version = "1.3";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vpelletier";
     repo = "python-ioctl-opt";
     tag = version;
-    hash = "sha256-OPQmJUrZIFPdoKitlqWvgMHkLSK2nC01Yy7UpGy+aP8=";
+    hash = "sha256-IdE1HZ0fj1Cv4bJRQOEv23O3bCiPUP4R10oGhSWjEXA=";
   };
 
   build-system = [ setuptools ];
