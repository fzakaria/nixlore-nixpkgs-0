From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cometx: Add missing runtime dependencies
Date: Sat, 16 May 2026 15:24:11 +0000
Message-ID: <520976.patch.9318ed905d39@nixpkgs.nixlore.dev>
In-Reply-To: <520976@nixpkgs.nixlore.dev>
References: <520976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520976/commits/9318ed905d396d0112dbe56a7adb485d8c72d549
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cometx/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/cometx/default.nix b/pkgs/development/python-modules/cometx/default.nix
index dcb8d0a3dfd9..29fde5dac071 100644
--- a/pkgs/development/python-modules/cometx/default.nix
+++ b/pkgs/development/python-modules/cometx/default.nix
@@ -13,6 +13,9 @@
   urllib3,
   zipfile2,
   tqdm,
+  reportlab,
+  streamlit,
+  boto3,
 }:
 
 buildPythonPackage rec {
@@ -40,6 +43,9 @@ buildPythonPackage rec {
     urllib3
     zipfile2
     tqdm
+    reportlab
+    streamlit
+    boto3
   ];
 
   # WARNING: Running the tests will create experiments, models, assets, etc.
