From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: enable fwupd by default
Date: Mon, 10 Nov 2025 21:59:51 +0000
Message-ID: <460485.patch.acab29c56863@nixpkgs.nixlore.dev>
In-Reply-To: <460485@nixpkgs.nixlore.dev>
References: <460485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460485/commits/acab29c56863de79788ddc921e4f27c651aa41fc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used by system info and other places.
---
 nixos/modules/services/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 4dcfecd7746d..99326ad5a24e 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -268,6 +268,7 @@ in
     services.upower.enable = config.powerManagement.enable;
     services.libinput.enable = mkDefault true;
     services.geoclue2.enable = mkDefault true;
+    services.fwupd.enable = mkDefault true;
 
     # Extra UDEV rules used by Solid
     services.udev.packages = [
