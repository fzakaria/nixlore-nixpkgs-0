From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandera: 0.30.1 -> 0.32.1
Date: Thu, 30 Jul 2026 07:42:01 +0000
Message-ID: <547336.patch.71a9885b06dd@nixpkgs.nixlore.dev>
In-Reply-To: <547336@nixpkgs.nixlore.dev>
References: <547336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547336/commits/71a9885b06dde1d4b4ecd0d1060714233d3132b1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandera/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
index 94d0c990ca52..9f6b965c3734 100644
--- a/pkgs/development/python-modules/pandera/default.nix
+++ b/pkgs/development/python-modules/pandera/default.nix
@@ -17,6 +17,9 @@
   typing-extensions,
   typing-inspect,
 
+  narwhals,
+  xarray,
+
   # optional-dependencies
   black,
   dask,
@@ -44,14 +47,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pandera";
-  version = "0.30.1";
+  version = "0.32.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unionai-oss";
     repo = "pandera";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JmD8p0Syt/Tgf9LiMWeug1dSPp4cyd7BtBfo6yi08xg=";
+    hash = "sha256-6xLrLPFjU3BMw/G8T4O48S8Ntx8EN29OQvSv2pCjIJg=";
   };
 
   build-system = [
@@ -65,6 +68,8 @@ buildPythonPackage (finalAttrs: {
     typeguard
     typing-extensions
     typing-inspect
+    narwhals
+    xarray
   ];
 
   optional-dependencies =
