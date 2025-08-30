From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.awslambdaric: unpin autoconf 2.71
Date: Sat, 30 Aug 2025 22:04:00 +0000
Message-ID: <438731.patch.19d37c206498@nixpkgs.nixlore.dev>
In-Reply-To: <438731@nixpkgs.nixlore.dev>
References: <438731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438731/commits/19d37c206498c1c3a325ffc9a5d9e543342d1e05
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awslambdaric/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awslambdaric/default.nix b/pkgs/development/python-modules/awslambdaric/default.nix
index fd34cef6ec6b..6147ee418a4f 100644
--- a/pkgs/development/python-modules/awslambdaric/default.nix
+++ b/pkgs/development/python-modules/awslambdaric/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   isPy27,
   pytestCheckHook,
-  autoconf271,
+  autoconf,
   automake,
   cmake,
   gcc,
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   ];
 
   nativeBuildInputs = [
-    autoconf271
+    autoconf
     automake
     cmake
     libtool
