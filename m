From: "Aaditya Watwe" <aaditya.watwe@nominal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nominal: add watwea as maintainer
Date: Wed, 21 Jan 2026 15:38:33 +0000
Message-ID: <482317.patch.703915c0cc33@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/703915c0cc3399e4e042b2176ee1dd1553381452
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nominal-api-protos/default.nix        | 5 ++++-
 pkgs/development/python-modules/nominal-api/default.nix  | 5 ++++-
 pkgs/development/python-modules/nominal/default.nix      | 9 ++++++---
 3 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nominal-api-protos/default.nix b/pkgs/development/python-modules/nominal-api-protos/default.nix
index 877ee6ba7743..c153500964f6 100644
--- a/pkgs/development/python-modules/nominal-api-protos/default.nix
+++ b/pkgs/development/python-modules/nominal-api-protos/default.nix
@@ -37,7 +37,10 @@ buildPythonPackage rec {
   meta = {
     description = "Generated protobuf client for the Nominal API";
     homepage = "https://pypi.org/project/nominal-api-protos/";
-    maintainers = with lib.maintainers; [ alkasm ];
+    maintainers = with lib.maintainers; [
+      alkasm
+      watwea
+    ];
     license = lib.licenses.unfree;
   };
 }
diff --git a/pkgs/development/python-modules/nominal-api/default.nix b/pkgs/development/python-modules/nominal-api/default.nix
index e751c42e7f40..c2c026b61249 100644
--- a/pkgs/development/python-modules/nominal-api/default.nix
+++ b/pkgs/development/python-modules/nominal-api/default.nix
@@ -33,7 +33,10 @@ buildPythonPackage rec {
   meta = {
     description = "Generated conjure client for the Nominal API";
     homepage = "https://pypi.org/project/nominal-api/";
-    maintainers = with lib.maintainers; [ alkasm ];
+    maintainers = with lib.maintainers; [
+      alkasm
+      watwea
+    ];
     license = lib.licenses.unfree;
   };
 }
diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
index d8faf3acf0e4..5e355e821106 100644
--- a/pkgs/development/python-modules/nominal/default.nix
+++ b/pkgs/development/python-modules/nominal/default.nix
@@ -5,7 +5,7 @@
   hatchling,
   requests,
   nominal-api,
-  nominal-streaming-py,
+  nominal-streaming,
   nominal-api-protos,
   python-dateutil,
   conjure-python-client,
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     requests
     conjure-python-client
     nominal-api
-    nominal-streaming-py
+    nominal-streaming
     python-dateutil
     pandas
     typing-extensions
@@ -98,6 +98,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/nominal-io/nominal-client";
     changelog = "https://github.com/nominal-io/nominal-client/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ alkasm ];
+    maintainers = with lib.maintainers; [
+      alkasm
+      watwea
+    ];
   };
 }
