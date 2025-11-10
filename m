From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aroccPackages.latest-unwrapped: 0-unstable-2025-03-05 -> 0-unstable-2025-11-09
Date: Mon, 10 Nov 2025 04:07:01 +0000
Message-ID: <460245.patch.c6567abbf1cb@nixpkgs.nixlore.dev>
In-Reply-To: <460245@nixpkgs.nixlore.dev>
References: <460245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460245/commits/c6567abbf1cbb10c28c86e6c4d41ace920c58c68
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/arocc/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/arocc/default.nix b/pkgs/development/compilers/arocc/default.nix
index 2372e60c421d..47bb659cbde6 100644
--- a/pkgs/development/compilers/arocc/default.nix
+++ b/pkgs/development/compilers/arocc/default.nix
@@ -2,18 +2,18 @@
   lib,
   fetchFromGitHub,
   callPackage,
-  zig_0_14,
+  zig,
 }:
 let
   versions = [
     {
-      zig = zig_0_14;
-      version = "0-unstable-2025-03-05";
+      inherit zig;
+      version = "0-unstable-2025-11-09";
       src = fetchFromGitHub {
         owner = "Vexu";
         repo = "arocc";
-        rev = "8c6bab43ba351fc045a1d262d8a8da4a11215e37";
-        hash = "sha256-J5Cj9UMwAMwH2JGby13FIKl5Qbj4N4XpSSY7zL21aoY=";
+        rev = "3fb778c201718bd82bf1f08cd46ea133c4697b76";
+        hash = "sha256-Hac+rhf7wB3KTs2OIfdcGVq2+H/81yXMl3cq//LUeRk=";
       };
     }
   ];
