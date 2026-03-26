From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gvisor: 20260316.0 -> 20260406.0
Date: Thu, 26 Mar 2026 07:04:56 +0000
Message-ID: <503624.patch.194ff685cd1d@nixpkgs.nixlore.dev>
In-Reply-To: <503624@nixpkgs.nixlore.dev>
References: <503624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503624/commits/194ff685cd1deff85298e8b0c3f09130035e9881
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvisor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 2d1fec6f6597..40232cc38810 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule {
   pname = "gvisor";
-  version = "20260316.0";
+  version = "20260406.0";
 
   # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
   # that can be used to build gvisor without bazel.
@@ -21,8 +21,8 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "google";
     repo = "gvisor";
-    rev = "7644cf3a343c39df4706458b27fa87e021187ac9";
-    hash = "sha256-L+SpxYthtuypW+6iP1wp7bqF8LiCwVNnzH7Obzh24ps=";
+    rev = "db8d2c9abca39156c61ee2769d52b8a11accbe16";
+    hash = "sha256-T0ilLqZTX2KNZdR7wuMnYimnL+G5Tbkd77IULCZE764=";
   };
 
   # Replace the placeholder with the actual path to ldconfig
