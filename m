From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.kafka-python: 2.3.2 -> 3.0.0
Date: Wed, 17 Jun 2026 18:14:48 +0000
Message-ID: <532742.patch.540ce4fb1c68@nixpkgs.nixlore.dev>
In-Reply-To: <532742@nixpkgs.nixlore.dev>
References: <532742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532742/commits/540ce4fb1c6862a6122cdd40095e12517c8c3ea8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kafka-python/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/kafka-python/default.nix b/pkgs/development/python-modules/kafka-python/default.nix
index 05a90a9f6624..3b71f3a8a428 100644
--- a/pkgs/development/python-modules/kafka-python/default.nix
+++ b/pkgs/development/python-modules/kafka-python/default.nix
@@ -23,17 +23,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kafka-python";
-  version = "2.3.2";
+  version = "3.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
-  disabled = pythonAtLeast "3.14";
-
   src = fetchFromGitHub {
     owner = "dpkp";
     repo = "kafka-python";
     tag = finalAttrs.version;
-    hash = "sha256-FC5ntcRy2iF2sqYVxWg11EcGA5ncpuUuQHOkBG0paog=";
+    hash = "sha256-eQGQWLXCtj9A5Gb7inyKPdVD+1Pxh8yPFdNEBkkk58c=";
   };
 
   build-system = [ setuptools ];
@@ -54,11 +52,11 @@ buildPythonPackage (finalAttrs: {
     "kafka.consumer"
     "kafka.coordinator"
     "kafka.metrics"
+    "kafka.net"
     "kafka.partitioner"
     "kafka.producer"
     "kafka.protocol"
     "kafka.record"
-    "kafka.sasl"
     "kafka.serializer"
     "kafka.vendor"
   ];
