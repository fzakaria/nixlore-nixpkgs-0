From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbus-python-client-gen: 0.8.4 -> 0.8.5
Date: Fri, 09 Oct 2026 20:36:57 +0000
Message-ID: <572236.patch.17bcc6cbcb25@nixpkgs.nixlore.dev>
In-Reply-To: <572236@nixpkgs.nixlore.dev>
References: <572236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572236/commits/17bcc6cbcb258879ca284b4afd35ca1a51144e41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbus-python-client-gen/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-python-client-gen/default.nix b/pkgs/development/python-modules/dbus-python-client-gen/default.nix
index 7cba9920bc4c..ae980dd92afd 100644
--- a/pkgs/development/python-modules/dbus-python-client-gen/default.nix
+++ b/pkgs/development/python-modules/dbus-python-client-gen/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dbus-python-client-gen";
-  version = "0.8.4";
+  version = "0.8.5";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "stratis-storage";
     repo = "dbus-python-client-gen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nmF6fdUgr7ACK7Pvy3ikc0Xjzfh6iTYNLc+rAf9I9Mg=";
+    hash = "sha256-O1fx/u83bP/6rblEYE6KASlV7gzIYXWMbZm5erPxCbM=";
   };
 
   build-system = [ setuptools ];
