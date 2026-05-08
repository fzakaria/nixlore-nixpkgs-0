From: "luytan" <luytan@khora.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asusd: remove default supergfxctl
Date: Fri, 08 May 2026 08:40:18 +0000
Message-ID: <517986.patch.bb8790440be6@nixpkgs.nixlore.dev>
In-Reply-To: <517986@nixpkgs.nixlore.dev>
References: <517986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517986/commits/bb8790440be627cac7315daed8dca4970f0cd997
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/asusd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
index 440f32c2b669..4956c86a1602 100644
--- a/nixos/modules/services/hardware/asusd.nix
+++ b/nixos/modules/services/hardware/asusd.nix
@@ -141,7 +141,6 @@ in
     systemd.packages = [ cfg.package ];
     services.dbus.packages = [ cfg.package ];
     services.udev.packages = [ cfg.package ];
-    services.supergfxd.enable = lib.mkDefault true;
   };
 
   meta.maintainers = pkgs.asusctl.meta.maintainers;
