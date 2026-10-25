From: "willow | laptop" <no@no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxst: Bumped version to 0.5.4
Date: Sun, 25 Oct 2026 22:42:58 +0000
Message-ID: <579006.patch.db96de7e2a56@nixpkgs.nixlore.dev>
In-Reply-To: <579006@nixpkgs.nixlore.dev>
References: <579006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579006/commits/db96de7e2a561ca4622d34652ec405cf442ce750
X-GitHub-Login: welololol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxst/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxst/default.nix b/pkgs/development/python-modules/lxst/default.nix
index f9c1d22427c8..2e2ed0d77d50 100644
--- a/pkgs/development/python-modules/lxst/default.nix
+++ b/pkgs/development/python-modules/lxst/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxst";
-  version = "0.5.0";
+  version = "0.5.4";
   format = "wheel";
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-k1HiWv/5iIuSjaeIIDyELX+1FHI3k15IJwxUwUutpM0=";
+    hash = "sha256-/q3rJE0SN4wnw12+SKJR/02wP688j1W3afnXZW0K3rc=";
   };
 
   # We can't use a postPatch here to do the substitution because the wheel is
