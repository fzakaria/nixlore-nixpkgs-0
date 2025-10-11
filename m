From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tenstorrent: add tt-smi
Date: Sat, 11 Oct 2025 03:41:10 +0000
Message-ID: <450888.patch.954d1e2a010e@nixpkgs.nixlore.dev>
In-Reply-To: <450888@nixpkgs.nixlore.dev>
References: <450888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450888/commits/954d1e2a010e8fa2627f6145ef22e524a728087f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/tenstorrent.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/tenstorrent.nix b/nixos/modules/hardware/tenstorrent.nix
index 2b9bac7b6afe..30840021b714 100644
--- a/nixos/modules/hardware/tenstorrent.nix
+++ b/nixos/modules/hardware/tenstorrent.nix
@@ -24,10 +24,9 @@ in
     ];
 
     environment.systemPackages = with pkgs; [
+      python3Packages.tt-smi
       tt-system-tools
     ];
-
-    # TODO: add tt-smi to environment.systemPackages once https://github.com/NixOS/nixpkgs/pull/444714 is merged
   };
 
   meta.maintainers = with lib.maintainers; [ RossComputerGuy ];
