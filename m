From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.misoc: switch to Gitea
Date: Fri, 30 Oct 2026 10:45:47 +0000
Message-ID: <580918.patch.19b5a3166848@nixpkgs.nixlore.dev>
In-Reply-To: <580918@nixpkgs.nixlore.dev>
References: <580918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580918/commits/19b5a31668482a9bd323ea56e8cc16a67db251e3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/misoc/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
index 74d73dc5c964..744befe829c9 100644
--- a/pkgs/development/python-modules/misoc/default.nix
+++ b/pkgs/development/python-modules/misoc/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromGitea,
 
   # dependencies
   pyserial,
@@ -19,8 +19,9 @@ buildPythonPackage {
   version = "0.12-unstable-2025-10-03";
   format = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "m-labs";
+  src = fetchFromGitea {
+    domain = "git.m-labs.hk";
+    owner = "M-Labs";
     repo = "misoc";
     rev = "59043e979f78934f2c2f99ac417c65aa0c7be0b9";
     hash = "sha256-dXamAZkLdTC9UeZV6biipsZN4LHO+ZLoXV4LO+L7HTM=";
