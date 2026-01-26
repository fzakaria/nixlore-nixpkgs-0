From: "Albin Parou" <albin.parou@exoscale.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wip
Date: Mon, 26 Jan 2026 17:09:54 +0000
Message-ID: <484080.patch.8ae40fc1cb16@nixpkgs.nixlore.dev>
In-Reply-To: <484080@nixpkgs.nixlore.dev>
References: <484080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484080/commits/8ae40fc1cb162bfef6a74444f4b2693c6cf449fb
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 056e79dbd08c..a270e2e7484f 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -58,7 +58,7 @@ let
   # Map video driver names to driver packages. FIXME: move into card-specific modules.
   videoDrivers =
     mapAttrs' (name: value: rec {
-      name = removePrefix "xf86-video-" builtins.trace value value.pname;
+      name = removePrefix "xf86-video-" (builtins.trace value value.pname);
       value = {
         modules = value;
       };
