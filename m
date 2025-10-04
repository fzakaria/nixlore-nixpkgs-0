From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] tla: be more specific with license
Date: Sat, 04 Oct 2025 14:58:25 +0000
Message-ID: <448555.patch.29aa01659798@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/29aa0165979877a878fc725fa103423fbac94cb2
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tla/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tla/package.nix b/pkgs/by-name/tl/tla/package.nix
index 9554be300e46..3d978d922b32 100644
--- a/pkgs/by-name/tl/tla/package.nix
+++ b/pkgs/by-name/tl/tla/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchurl,
   which,
@@ -41,6 +42,6 @@ stdenv.mkDerivation rec {
     description = "GNU Arch (aka. `tla'), a distributed revision control system";
     mainProgram = "tla";
     homepage = "https://www.gnu.org/software/gnu-arch/";
-    license = "GPL";
+    license = lib.licenses.gpl2Plus;
   };
 }
