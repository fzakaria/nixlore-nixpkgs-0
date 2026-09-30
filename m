From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alibabacloud-ecs20140526: 7.11.5 -> 7.11.6
Date: Wed, 30 Sep 2026 11:05:13 +0000
Message-ID: <568589.patch.ec34d389a9e9@nixpkgs.nixlore.dev>
In-Reply-To: <568589@nixpkgs.nixlore.dev>
References: <568589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568589/commits/ec34d389a9e92c99e7537168bc3f52ae7f1bd8d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-ecs20140526/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
index 26f861892fff..b60b79a4b5d3 100644
--- a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-ecs20140526";
-  version = "7.11.5";
+  version = "7.11.6";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_ecs20140526";
     inherit (finalAttrs) version;
-    hash = "sha256-yO0Xtx3isKkkHT36xZMt+S1uu1QudJGtr7eyGMr5j80=";
+    hash = "sha256-kOoCcXt9VAiRdOypuMS3rVQkcy/sBjc7VDiNXhPBZCo=";
   };
 
   build-system = [ setuptools ];
