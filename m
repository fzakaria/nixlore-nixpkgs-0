From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yubikey-manager: add missing package option
Date: Wed, 03 Sep 2025 22:45:12 +0000
Message-ID: <440007.patch.ebf7f1c86b16@nixpkgs.nixlore.dev>
In-Reply-To: <440007@nixpkgs.nixlore.dev>
References: <440007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440007/commits/ebf7f1c86b16ac509edfb85bcbce626dcbbec12b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/yubikey-manager.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/yubikey-manager.nix b/nixos/modules/programs/yubikey-manager.nix
index 1dc2b15e202c..3f38beabf474 100644
--- a/nixos/modules/programs/yubikey-manager.nix
+++ b/nixos/modules/programs/yubikey-manager.nix
@@ -12,6 +12,8 @@ in
   options = {
     programs.yubikey-manager = {
       enable = lib.mkEnableOption "yubikey-manager";
+
+      package = lib.mkPackageOption pkgs "yubikey-manager" { };
     };
   };
 
