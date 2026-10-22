From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kernel: add uas to default initrd modules
Date: Thu, 22 Oct 2026 18:35:12 +0000
Message-ID: <577490.patch.12ced859c4d7@nixpkgs.nixlore.dev>
In-Reply-To: <577490@nixpkgs.nixlore.dev>
References: <577490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577490/commits/12ced859c4d794a50e66a1222954b42aa8e62cdd
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 2fb9f2114c36..02f94ed6ac85 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -342,6 +342,9 @@ in
           "sd_mod"
           "sr_mod"
 
+          # USB Attached SCSI
+          "uas"
+
           # SD cards and internal eMMC drives.
           "mmc_block"
 
