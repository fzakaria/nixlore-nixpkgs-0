From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] nixos/linyaps: add linyaps-web-store-installer
Date: Tue, 07 Oct 2025 17:44:14 +0000
Message-ID: <449581.patch.acc468e93e60@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/acc468e93e6075c8255d69fbd919806646fbe863
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/linyaps.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktops/linyaps.nix b/nixos/modules/services/desktops/linyaps.nix
index 993a29167e89..ebbf57e0fcb0 100644
--- a/nixos/modules/services/desktops/linyaps.nix
+++ b/nixos/modules/services/desktops/linyaps.nix
@@ -22,6 +22,8 @@ in
       package = lib.mkPackageOption pkgs "linyaps" { };
 
       boxPackage = lib.mkPackageOption pkgs "linyaps-box" { };
+
+      webStoreInstallerPackage = lib.mkPackageOption pkgs "linyaps-web-store-installer" { };
     };
   };
 
@@ -33,6 +35,7 @@ in
       systemPackages = [
         cfg.package
         cfg.boxPackage
+        cfg.webStoreInstallerPackage
       ];
     };
 
