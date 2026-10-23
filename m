From: "Aveline Noir" <jm5905938@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mm-tools: add jm5905938 as maintainer
Date: Fri, 23 Oct 2026 10:48:43 +0000
Message-ID: <577754.patch.ef2d147f12cf@nixpkgs.nixlore.dev>
In-Reply-To: <577754@nixpkgs.nixlore.dev>
References: <577754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577754/commits/ef2d147f12cf21c141ccbab9fe8d77ec360a2d3e
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/mm-tools/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mm-tools/default.nix b/pkgs/os-specific/linux/mm-tools/default.nix
index 5185bedf371e..3ea4da7a7727 100644
--- a/pkgs/os-specific/linux/mm-tools/default.nix
+++ b/pkgs/os-specific/linux/mm-tools/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   linux,
 }:
@@ -14,6 +15,6 @@ stdenv.mkDerivation {
   meta = {
     inherit (linux.meta) license platforms;
     description = "Set of virtual memory tools";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.jm5905938 ];
   };
 }
