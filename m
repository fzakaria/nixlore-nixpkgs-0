From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/rustical: migrate to nspawn test
Date: Fri, 12 Jun 2026 10:23:46 +0000
Message-ID: <531003.patch.ac0b56ee3a2d@nixpkgs.nixlore.dev>
In-Reply-To: <531003@nixpkgs.nixlore.dev>
References: <531003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531003/commits/ac0b56ee3a2d2f8e902fdb09861a76fb2cd75c66
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/rustical.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/web-apps/rustical.nix b/nixos/tests/web-apps/rustical.nix
index d55f14ba3a3d..15a718e87702 100644
--- a/nixos/tests/web-apps/rustical.nix
+++ b/nixos/tests/web-apps/rustical.nix
@@ -13,7 +13,7 @@ in
 
   meta.maintainers = pkgs.rustical.meta.maintainers;
 
-  nodes.machine =
+  containers.machine =
     {
       pkgs,
       ...
@@ -28,7 +28,7 @@ in
 
   testScript =
     {
-      nodes,
+      containers,
       ...
     }:
     let
