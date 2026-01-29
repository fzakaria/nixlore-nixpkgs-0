From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.testrepository: 0.0.21 -> 0.0.22
Date: Thu, 29 Jan 2026 20:17:16 +0000
Message-ID: <485126.patch.5b7cfa80b70a@nixpkgs.nixlore.dev>
In-Reply-To: <485126@nixpkgs.nixlore.dev>
References: <485126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485126/commits/5b7cfa80b70afb634656694c6ea2381adc42b49e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/testrepository/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testrepository/default.nix b/pkgs/development/python-modules/testrepository/default.nix
index d30375552f04..7201607c9392 100644
--- a/pkgs/development/python-modules/testrepository/default.nix
+++ b/pkgs/development/python-modules/testrepository/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "testrepository";
-  version = "0.0.21";
+  version = "0.0.22";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Nor89+CQs8aIvddUol9kvDFOUSuBb4xxufn8F9w3o9k=";
+    hash = "sha256-P2OTyehG2QxWqDxD+2uAPKEexMbvvlPJTOW1xiqsNxM=";
   };
 
   nativeCheckInputs = [ testresources ];
