From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware/nvidia: fix typo in description of prime.offload.enableOffloadCmd
Date: Sun, 06 Sep 2026 23:10:54 +0000
Message-ID: <560719.patch.22d863bacdb5@nixpkgs.nixlore.dev>
In-Reply-To: <560719@nixpkgs.nixlore.dev>
References: <560719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560719/commits/22d863bacdb556bb75396b27e6299aa8a3b415de
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 248f45584e9b..68ed2cb3a3fb 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -225,7 +225,7 @@ in
 
         Example usage: `nvidia-offload sauerbraten_client`
 
-        This script can be renamed with {option}`hardware.nvidia.prime.offload.enableOffloadCmd`.
+        This script can be renamed with {option}`hardware.nvidia.prime.offload.offloadCmdMainProgram`.
       '';
       prime.offload.offloadCmdMainProgram = lib.mkOption {
         type = lib.types.str;
