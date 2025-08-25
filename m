From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: Default configuration for empty disk image qemu devices.
Date: Mon, 25 Aug 2025 06:31:16 +0000
Message-ID: <436688.patch.8fc8c3e12efa@nixpkgs.nixlore.dev>
In-Reply-To: <436688@nixpkgs.nixlore.dev>
References: <436688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436688/commits/8fc8c3e12efaf15912089254c81d7478c142aa44
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 0cc1b1146a84..a35b9101c3d4 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -480,6 +480,7 @@ in
             };
             options.driveConfig = mkOption {
               type = lib.types.submodule driveOptions;
+              default = { };
               description = "Drive configuration to pass to {option}`virtualisation.qemu.drives`";
             };
           }
