From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.alibabacloud-ecs20140526: 7.11.6 -> 7.11.8
Date: Fri, 30 Oct 2026 09:06:27 +0000
Message-ID: <580881.patch.41ae9670c802@nixpkgs.nixlore.dev>
In-Reply-To: <580881@nixpkgs.nixlore.dev>
References: <580881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580881/commits/41ae9670c802d0424bac9e949860985ab16fae74
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-ecs20140526/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
index b60b79a4b5d3..63b6fa98920b 100644
--- a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-ecs20140526";
-  version = "7.11.6";
+  version = "7.11.8";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_ecs20140526";
     inherit (finalAttrs) version;
-    hash = "sha256-kOoCcXt9VAiRdOypuMS3rVQkcy/sBjc7VDiNXhPBZCo=";
+    hash = "sha256-rzTtstKjGvIC18cnEfXb0IE4j9FzXkF3C/LJy0kqPVE=";
   };
 
   build-system = [ setuptools ];
