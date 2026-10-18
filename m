From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fceumm: 0-unstable-2026-09-26 -> 0-unstable-2026-10-11
Date: Sun, 18 Oct 2026 09:29:28 +0000
Message-ID: <575540.patch.ecc85cfd7b1f@nixpkgs.nixlore.dev>
In-Reply-To: <575540@nixpkgs.nixlore.dev>
References: <575540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575540/commits/ecc85cfd7b1f7c561fe4cf49f324e546667fa8e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fceumm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fceumm.nix b/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
index efd8bf0f8f5e..65e809348113 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fceumm";
-  version = "0-unstable-2026-09-26";
+  version = "0-unstable-2026-10-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-fceumm";
-    rev = "7a542dab1e87679921962a9f056186eca425c0c2";
-    hash = "sha256-hW+6G55jatvPswkJuWvuFcQUwo2mO8bWboUXhZgdz24=";
+    rev = "ac0d00a7fc01166f84c7bac01d1084ebfd2b865e";
+    hash = "sha256-AUffvClAO0/DJdaecrJVAp1rzeoGqkT71jeliykYcAE=";
   };
 
   meta = {
