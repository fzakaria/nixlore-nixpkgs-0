From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.lenovo-legion-module: mark broken for kernel < 6.5
Date: Thu, 19 Nov 2026 21:38:42 +0000
Message-ID: <590617.patch.2a116aea0756@nixpkgs.nixlore.dev>
In-Reply-To: <590617@nixpkgs.nixlore.dev>
References: <590617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590617/commits/2a116aea0756afc92efcc983c60dc976e7fe4ef2
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/lenovo-legion/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lenovo-legion/default.nix b/pkgs/os-specific/linux/lenovo-legion/default.nix
index f3e3b47139ae..0a0c077eab65 100644
--- a/pkgs/os-specific/linux/lenovo-legion/default.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/default.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Only;
     platforms = [ "x86_64-linux" ];
     maintainers = [ lib.maintainers.ulrikstrid ];
-    broken = kernel.kernelOlder "5.15";
+    broken = kernel.kernelOlder "6.5";
   };
 }
