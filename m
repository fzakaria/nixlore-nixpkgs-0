From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.alibabacloud-sls20201230: 5.15.0 -> 5.15.1
Date: Sat, 12 Sep 2026 07:18:31 +0000
Message-ID: <562503.patch.57156db7130a@nixpkgs.nixlore.dev>
In-Reply-To: <562503@nixpkgs.nixlore.dev>
References: <562503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562503/commits/57156db7130a731fdf9b52912fe80d6a21563d70
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sls20201230/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix b/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix
index e5c1de9db03e..f57828702108 100644
--- a/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sls20201230";
-  version = "5.15.0";
+  version = "5.15.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_sls20201230";
     inherit (finalAttrs) version;
-    hash = "sha256-z2r5kjqJmlRZNeV44Mfa7F2Mss2GpR7viP5u219kVdw=";
+    hash = "sha256-1uX0IGR+DmrTIieMUXxIkcZPpscl42K0m45xTHavWWU=";
   };
 
   build-system = [ setuptools ];
