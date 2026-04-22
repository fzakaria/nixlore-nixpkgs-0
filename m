From: "confusedalex" <alex@confusedalex.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-init: fix example of extraBin
Date: Wed, 22 Apr 2026 14:02:26 +0000
Message-ID: <512387.patch.9880f9dd708d@nixpkgs.nixlore.dev>
In-Reply-To: <512387@nixpkgs.nixlore.dev>
References: <512387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512387/commits/9880f9dd708dcf8bb10e496b80117a6390eb5033
X-GitHub-Login: confusedalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 370fceb94844..4f19ca1edf44 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -248,7 +248,7 @@ in
       '';
       example = literalExpression ''
         {
-          umount = ''${pkgs.util-linux}/bin/umount;
+          umount = "''${pkgs.util-linux}/bin/umount";
         }
       '';
       type = types.attrsOf types.path;
