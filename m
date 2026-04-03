From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: fix typo
Date: Fri, 03 Apr 2026 22:27:01 +0000
Message-ID: <506421.patch.277647238f2f@nixpkgs.nixlore.dev>
In-Reply-To: <506421@nixpkgs.nixlore.dev>
References: <506421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506421/commits/277647238f2f81d047805a757b74af99e365aef9
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 60844d6b9bf8..7b9d1c1ff142 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1931,7 +1931,7 @@ let
       description = ''
         Whether to manage network configuration using {command}`systemd-network`.
 
-        This also enables {option}`systemd.networkd.enable`.
+        This also enables {option}`systemd.network.enable`.
       '';
     };
 
