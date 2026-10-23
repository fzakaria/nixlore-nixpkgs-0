From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-tvm-ffi: 0.1.14-post1 -> 0.1.15-post0
Date: Fri, 23 Oct 2026 19:59:52 +0000
Message-ID: <578020.patch.19dbc7dfc98a@nixpkgs.nixlore.dev>
In-Reply-To: <578020@nixpkgs.nixlore.dev>
References: <578020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578020/commits/19dbc7dfc98a0019c80143c335ea634c3f69f0c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-tvm-ffi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apache-tvm-ffi/default.nix b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
index b7834b42f58c..68bb9dcbe323 100644
--- a/pkgs/development/python-modules/apache-tvm-ffi/default.nix
+++ b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apache-tvm-ffi";
-  version = "0.1.14-post1";
+  version = "0.1.15-post0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     repo = "tvm-ffi";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-HoyzO0koOBH7ZVb29Mhxjx8NPHxRfOHccvjNR6AHmSg=";
+    hash = "sha256-YY6dt8a4XOdnZhwWOGNpQfIYurm36Xo1tVWEM/i90sI=";
   };
 
   postPatch = ''
