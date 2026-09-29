From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.lkrg: add FlorianFranzen as maintainer
Date: Tue, 29 Sep 2026 20:40:45 +0000
Message-ID: <568376.patch.7b0613b3eb07@nixpkgs.nixlore.dev>
In-Reply-To: <568376@nixpkgs.nixlore.dev>
References: <568376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568376/commits/7b0613b3eb0798c866db5c37ebc84b193ac5353e
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-1)
---
 pkgs/os-specific/linux/lkrg/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lkrg/default.nix b/pkgs/os-specific/linux/lkrg/default.nix
index fe62273bfb0b..69cc2275f75f 100644
--- a/pkgs/os-specific/linux/lkrg/default.nix
+++ b/pkgs/os-specific/linux/lkrg/default.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = "LKRG performs runtime integrity checking of the Linux kernel and detection of security vulnerability exploits against the kernel.";
     homepage = "https://lkrg.org/";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ chivay ];
+    maintainers = with lib.maintainers; [
+      chivay
+      FlorianFranzen
+    ];
     platforms = lib.platforms.linux;
     broken = kernel.kernelOlder "5.10" || isKernelRT;
   };
