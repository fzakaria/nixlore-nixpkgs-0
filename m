From: "Armel Cloarec" <armel@armelclo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/phosh: add phosh-mobile-settings
Date: Fri, 22 May 2026 12:59:16 +0000
Message-ID: <523022.patch.4c0c13d621a1@nixpkgs.nixlore.dev>
In-Reply-To: <523022@nixpkgs.nixlore.dev>
References: <523022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523022/commits/4c0c13d621a181950f8a589e2059b5cfb620e023
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/phosh.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/phosh.nix b/nixos/modules/services/desktop-managers/phosh.nix
index 44ba1afea54c..c38396bd064d 100644
--- a/nixos/modules/services/desktop-managers/phosh.nix
+++ b/nixos/modules/services/desktop-managers/phosh.nix
@@ -241,6 +241,7 @@ in
       pkgs.phoc
       cfg.package
       pkgs.stevia
+      pkgs.phosh-mobile-settings
     ];
 
     systemd.packages = [ cfg.package ];
