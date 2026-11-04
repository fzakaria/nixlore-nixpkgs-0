From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-tvm-ffi: 0.1.15-post0 -> 0.1.15-post2
Date: Wed, 04 Nov 2026 17:04:44 +0000
Message-ID: <583238.patch.6f638465af38@nixpkgs.nixlore.dev>
In-Reply-To: <583238@nixpkgs.nixlore.dev>
References: <583238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583238/commits/6f638465af3879485520af0014f51ed927afe371
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-tvm-ffi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apache-tvm-ffi/default.nix b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
index 68bb9dcbe323..bc93c5ba1fc0 100644
--- a/pkgs/development/python-modules/apache-tvm-ffi/default.nix
+++ b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apache-tvm-ffi";
-  version = "0.1.15-post0";
+  version = "0.1.15-post2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     repo = "tvm-ffi";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-YY6dt8a4XOdnZhwWOGNpQfIYurm36Xo1tVWEM/i90sI=";
+    hash = "sha256-+7/nIa3IcEO+El5hpLLyead/yQR9rZLX4BmrfP1wRJQ=";
   };
 
   postPatch = ''
