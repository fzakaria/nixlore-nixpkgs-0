From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/waydroid: fix systemd service
Date: Thu, 01 Jan 2026 03:58:28 +0000
Message-ID: <475786.patch.a19b01531940@nixpkgs.nixlore.dev>
In-Reply-To: <475786@nixpkgs.nixlore.dev>
References: <475786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475786/commits/a19b01531940ea34a761c0f79f22856043e1e0da
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/waydroid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
index 706ee115ba8c..27c1e27083c8 100644
--- a/nixos/modules/virtualisation/waydroid.nix
+++ b/nixos/modules/virtualisation/waydroid.nix
@@ -66,7 +66,7 @@ in
       serviceConfig = {
         Type = "dbus";
         UMask = "0022";
-        ExecStart = "${cfg.package}/bin/waydroid -w container start";
+        ExecStart = "${cfg.package}/bin/waydroid container start";
         BusName = "id.waydro.Container";
       };
     };
