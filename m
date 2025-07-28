From: "Glib Shpychka" <23005347+gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbguard: update option description
Date: Mon, 28 Jul 2025 12:27:37 +0000
Message-ID: <429073.patch.56c1e24d0766@nixpkgs.nixlore.dev>
In-Reply-To: <429073@nixpkgs.nixlore.dev>
References: <429073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429073/commits/56c1e24d076604afa9ce7c3d1aaec2c791af6cd5
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/usbguard.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
index 80780510e21c..ef06910b1497 100644
--- a/nixos/modules/services/security/usbguard.nix
+++ b/nixos/modules/services/security/usbguard.nix
@@ -50,11 +50,7 @@ in
     services.usbguard = {
       enable = lib.mkEnableOption "USBGuard daemon";
 
-      package = lib.mkPackageOption pkgs "usbguard" {
-        extraDescription = ''
-          If you do not need the Qt GUI, use `pkgs.usbguard-nox` to save disk space.
-        '';
-      };
+      package = lib.mkPackageOption pkgs "usbguard" { };
 
       ruleFile = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
