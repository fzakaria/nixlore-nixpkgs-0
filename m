From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.deepdiff: provide pytz for tests
Date: Thu, 05 Feb 2026 01:24:13 +0000
Message-ID: <487095.patch.2a31372cb984@nixpkgs.nixlore.dev>
In-Reply-To: <487095@nixpkgs.nixlore.dev>
References: <487095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487095/commits/2a31372cb9846008b550d69e86d14f975463d418
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and bring them in alphabetical order.
---
 .../python-modules/deepdiff/default.nix            | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
index 0c0478fc751c..fc51d319ed94 100644
--- a/pkgs/development/python-modules/deepdiff/default.nix
+++ b/pkgs/development/python-modules/deepdiff/default.nix
@@ -18,12 +18,13 @@
   # tests
   jsonpickle,
   numpy,
+  pandas,
+  polars,
+  pydantic,
   pytestCheckHook,
   python-dateutil,
-  pydantic,
+  pytz,
   tomli-w,
-  polars,
-  pandas,
   uuid6,
 }:
 
@@ -60,12 +61,13 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     jsonpickle
     numpy
+    pandas
+    polars
+    pydantic
     pytestCheckHook
     python-dateutil
-    pydantic
+    pytz
     tomli-w
-    polars
-    pandas
     uuid6
   ]
   ++ lib.concatAttrValues optional-dependencies;
