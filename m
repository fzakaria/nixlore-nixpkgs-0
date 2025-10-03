From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/linyaps: add linyaps-web-store-installer
Date: Fri, 03 Oct 2025 05:48:24 +0000
Message-ID: <448147.patch.495f606f98bb@nixpkgs.nixlore.dev>
In-Reply-To: <448147@nixpkgs.nixlore.dev>
References: <448147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448147/commits/495f606f98bb9e05e9907400ede39d1fc26f2d73
X-GitHub-Login: HHR2020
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
 
