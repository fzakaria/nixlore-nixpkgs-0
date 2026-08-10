From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-ecs20140526: 7.9.4 -> 7.9.6
Date: Mon, 10 Aug 2026 05:36:30 +0000
Message-ID: <551011.patch.4c45841463f0@nixpkgs.nixlore.dev>
In-Reply-To: <551011@nixpkgs.nixlore.dev>
References: <551011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551011/commits/4c45841463f0723928f93d20af55e43c8da05b24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-ecs20140526/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
index 9733be5758f3..ddb894ebf7d1 100644
--- a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-ecs20140526";
-  version = "7.9.4";
+  version = "7.9.6";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_ecs20140526";
     inherit (finalAttrs) version;
-    hash = "sha256-3RWXAjeC6UuvRgy12XZ+FWvzzj/jaRs/QbBebIftYd0=";
+    hash = "sha256-mOvGXax5umOIXOMasKdTUi+Hd8nlKBbuKUeplNhJh64=";
   };
 
   build-system = [ setuptools ];
