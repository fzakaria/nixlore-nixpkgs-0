From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.alibabacloud-ram20150501: 1.3.0 -> 1.5.0
Date: Thu, 05 Nov 2026 00:42:44 +0000
Message-ID: <583401.patch.de59a53d8275@nixpkgs.nixlore.dev>
In-Reply-To: <583401@nixpkgs.nixlore.dev>
References: <583401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583401/commits/de59a53d8275cd4e02fdc9f91c2db330598f164e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-ram20150501/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-ram20150501/default.nix b/pkgs/development/python-modules/alibabacloud-ram20150501/default.nix
index 98b43d74dfc6..8c8a667350d7 100644
--- a/pkgs/development/python-modules/alibabacloud-ram20150501/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-ram20150501/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-ram20150501";
-  version = "1.3.0";
+  version = "1.5.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_ram20150501";
     inherit (finalAttrs) version;
-    hash = "sha256-Ww0TQVU3JQyflaTTLZvxhYL7OEbULHnRai5ewCHFAu4=";
+    hash = "sha256-iwMaYqTj+9cS+4bCjZgkQdelh/2kZ6fsBUTgiTjFuzU=";
   };
 
   build-system = [ setuptools ];
