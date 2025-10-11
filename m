From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.systems.examples.ppc64-elfv1: Drop manual fix of rust.rustcTarget
Date: Sat, 11 Oct 2025 18:57:23 +0000
Message-ID: <451087.patch.8448c2891970@nixpkgs.nixlore.dev>
In-Reply-To: <451087@nixpkgs.nixlore.dev>
References: <451087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451087/commits/8448c289197007e00b41c42999c3472c8ffa9e44
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ABI is now simplified automatically.
---
 lib/systems/examples.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index cdd28b1ddde1..47c3cf0c9558 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -23,7 +23,6 @@ rec {
 
   ppc64-elfv1 = {
     config = "powerpc64-unknown-linux-gnuabielfv1";
-    rust.rustcTarget = "powerpc64-unknown-linux-gnu";
   };
   ppc64-elfv2 = {
     config = "powerpc64-unknown-linux-gnuabielfv2";
