From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.gfx9: add gfx950
Date: Fri, 04 Dec 2026 13:18:19 +0000
Message-ID: <597499.patch.a5232acbfda3@nixpkgs.nixlore.dev>
In-Reply-To: <597499@nixpkgs.nixlore.dev>
References: <597499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597499/commits/a5232acbfda36ccd7b62b2972bf330f3c6548619
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gfx950 (MI350X/MI355X) is already part of clr's default gpuTargets
(#514731) but was missing from the gfx9 scope.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/7/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/rocm-modules/7/default.nix b/pkgs/development/rocm-modules/7/default.nix
index bd70effdfbd6..6ef44a108b01 100644
--- a/pkgs/development/rocm-modules/7/default.nix
+++ b/pkgs/development/rocm-modules/7/default.nix
@@ -320,6 +320,7 @@ outer
     "gfx908"
     "gfx90a"
     "gfx942"
+    "gfx950"
   ];
   gfx10 = scopeForArches [
     "gfx1010"
