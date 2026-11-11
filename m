From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fceumm: 0-unstable-2026-10-11 -> 0-unstable-2026-11-02
Date: Wed, 11 Nov 2026 14:19:10 +0000
Message-ID: <586740.patch.f2d4e0c188c6@nixpkgs.nixlore.dev>
In-Reply-To: <586740@nixpkgs.nixlore.dev>
References: <586740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586740/commits/f2d4e0c188c6de7e86b6abc668ca3602d0184075
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fceumm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fceumm.nix b/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
index 65e809348113..5e9824d15b54 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fceumm";
-  version = "0-unstable-2026-10-11";
+  version = "0-unstable-2026-11-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-fceumm";
-    rev = "ac0d00a7fc01166f84c7bac01d1084ebfd2b865e";
-    hash = "sha256-AUffvClAO0/DJdaecrJVAp1rzeoGqkT71jeliykYcAE=";
+    rev = "e0f3086a8104f8fbbe49a2615b10401504a9533f";
+    hash = "sha256-38vHpaJj/C6lMo7nplN3vKJCL0tVLsOIM2rNnH+wrK4=";
   };
 
   meta = {
