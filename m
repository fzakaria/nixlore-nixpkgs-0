From: =?utf-8?q?Andreas_St=C3=BChrk?= <andreas.stuehrk@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rospkg: Fix attribute typo
Date: Thu, 20 Nov 2025 15:14:47 +0000
Message-ID: <463507.patch.ca58ca644575@nixpkgs.nixlore.dev>
In-Reply-To: <463507@nixpkgs.nixlore.dev>
References: <463507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463507/commits/ca58ca64457523963d8be12f87da39ccf33e0686
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rospkg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
index 5445aa1023dc..06c95ad2f8a8 100644
--- a/pkgs/development/python-modules/rospkg/default.nix
+++ b/pkgs/development/python-modules/rospkg/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportCheck = [ "rospkg" ];
+  pythonImportsCheck = [ "rospkg" ];
 
   meta = {
     description = "ROS package library for Python";
