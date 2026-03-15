From: "Benjamin Doron" <benjamin.doron@9elements.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] pkgs: linuxPackages.vmware: workstation-17.6.3-20250728 -> workstation-25h2-20251015
Date: Sun, 15 Mar 2026 17:04:33 +0000
Message-ID: <500139.patch.a51afcf7af64@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/a51afcf7af642e967977dd14e5c2f4495a398ee2
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Benjamin Doron <benjamin.doron@9elements.com>
(cherry picked from commit 4fce4d008099f6f6a2af12cb48269dab2f8bd653)
---
 pkgs/os-specific/linux/vmware/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
index 95c700e7bafa..12cf51154135 100644
--- a/pkgs/os-specific/linux/vmware/default.nix
+++ b/pkgs/os-specific/linux/vmware/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vmware-modules";
-  version = "workstation-17.6.3-20250728-${kernel.version}";
+  version = "workstation-25h2-20251015-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "philipl";
     repo = "vmware-host-modules";
-    rev = "6797e552638a28d1fa1e9ebd7ab5d3c628671ba0";
-    hash = "sha256-KCLxAF6UtNIdKcDoANviln2RJuz1Ld8jq5QFW9ONghs=";
+    rev = "5c80f597017882f76e9c7ffd48a292a4b7c860fe";
+    hash = "sha256-EFOkzwul1QCaKUBwFqH8uIsIUcvtEmxYVaE/OdoHdZI=";
   };
 
   hardeningDisable = [ "pic" ];
