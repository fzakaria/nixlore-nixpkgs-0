From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smg-grpc-servicer: 0.5.3 -> 0.5.5
Date: Tue, 16 Jun 2026 09:29:10 +0000
Message-ID: <532244.patch.fcd31344c3da@nixpkgs.nixlore.dev>
In-Reply-To: <532244@nixpkgs.nixlore.dev>
References: <532244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532244/commits/fcd31344c3da2cbd921c5852e3c935a5facf5429
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smg-grpc-servicer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smg-grpc-servicer/default.nix b/pkgs/development/python-modules/smg-grpc-servicer/default.nix
index 701466ef7a54..c367990e4103 100644
--- a/pkgs/development/python-modules/smg-grpc-servicer/default.nix
+++ b/pkgs/development/python-modules/smg-grpc-servicer/default.nix
@@ -14,7 +14,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "smg-grpc-servicer";
-  version = "0.5.3";
+  version = "0.5.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     format = "setuptools";
     pname = "smg_grpc_servicer";
     inherit (finalAttrs) version;
-    hash = "sha256-/stjZWK+5XSTmD9iIRWq+dqthd5kRhty6F7Ffvbfr74=";
+    hash = "sha256-g3SCR/WjoSpxoq1a+Elvf9z+kAvb8nGgayMRMR/q4d8=";
   };
 
   build-system = [
