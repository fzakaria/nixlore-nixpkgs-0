From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/image: fix typo in repart.nix
Date: Fri, 23 Jan 2026 15:17:53 +0000
Message-ID: <483100.patch.f4fcabee1a5a@nixpkgs.nixlore.dev>
In-Reply-To: <483100@nixpkgs.nixlore.dev>
References: <483100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483100/commits/f4fcabee1a5a27cf303cd211ed10a8dcd6bd0efd
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/repart.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 047142dc468a..7f53c62fecbe 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -228,7 +228,7 @@ in
             contents = {
               "/EFI/BOOT/BOOTX64.EFI".source =
                 "''${pkgs.systemd}/lib/systemd/boot/efi/systemd-bootx64.efi";
-            }
+            };
             repartConfig = {
               Type = "esp";
               Format = "vfat";
