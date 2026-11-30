From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.smsplus-gx: 0-unstable-2026-09-04 -> 0-unstable-2026-11-23
Date: Mon, 30 Nov 2026 19:12:50 +0000
Message-ID: <595738.patch.d524015e25ba@nixpkgs.nixlore.dev>
In-Reply-To: <595738@nixpkgs.nixlore.dev>
References: <595738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595738/commits/d524015e25ba439d3168bcafbf69fc898e7e853a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix b/pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix
index a24bdd80c3fd..5c976421ead1 100644
--- a/pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "smsplus";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-11-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "smsplus-gx";
-    rev = "3844b46caa926b6494987b97da63092818c4ddef";
-    hash = "sha256-1DAxk0C6ee0WyYih4jOkVeegazegQBTumqH0WOkos+U=";
+    rev = "ebb3fe198834b655162aed6a58cba270ff3de508";
+    hash = "sha256-9ONeReOgA2eDVLpGqa5dzN1t1FUcVxp+asaavb9QJzg=";
   };
 
   meta = {
