From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois.postula@fslabs.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] nominal: add missing runtime dependencies
Date: Wed, 21 Jan 2026 15:38:29 +0000
Message-ID: <482317.patch.9cdb1c3b7518@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/9cdb1c3b751886d6d455b321c0944bccb63827f7
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nominal/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
index 8a17256c57b1..3e63e0d525a4 100644
--- a/pkgs/development/python-modules/nominal/default.nix
+++ b/pkgs/development/python-modules/nominal/default.nix
@@ -17,6 +17,12 @@
   ffmpeg-python,
   pytest-cov-stub,
   pytestCheckHook,
+  cachetools,
+  openpyxl,
+  polars,
+  rich,
+  truststore,
+  urllib3,
 }:
 
 buildPythonPackage rec {
@@ -45,6 +51,12 @@ buildPythonPackage rec {
     pyyaml
     tabulate
     ffmpeg-python
+    cachetools
+    openpyxl
+    polars
+    rich
+    truststore
+    urllib3
   ];
 
   optional-dependencies = {
