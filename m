From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/clevis: Fix executable names for extraUtilsCommands
Date: Tue, 17 Feb 2026 07:32:49 +0000
Message-ID: <491314.patch.dd63c33eef7e@nixpkgs.nixlore.dev>
In-Reply-To: <491314@nixpkgs.nixlore.dev>
References: <491314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491314/commits/dd63c33eef7ecf9b0073cfa11e53a94770cf2df9
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/clevis.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
index 121f0d4cc27f..be6615bbc439 100644
--- a/nixos/modules/system/boot/clevis.nix
+++ b/nixos/modules/system/boot/clevis.nix
@@ -78,8 +78,8 @@ in
         copy_bin_and_libs ${pkgs.curl}/bin/curl
         copy_bin_and_libs ${pkgs.bashNonInteractive}/bin/bash
         copy_bin_and_libs ${pkgs.cryptsetup}/bin/cryptsetup
-        copy_bin_and_libs ${pkgs.gnused}/bin/gnused
-        copy_bin_and_libs ${pkgs.gnugrep}/bin/gnugrep
+        copy_bin_and_libs ${pkgs.gnused}/bin/sed
+        copy_bin_and_libs ${pkgs.gnugrep}/bin/grep
 
         copy_bin_and_libs ${pkgs.tpm2-tools}/bin/.tpm2-wrapped
         mv $out/bin/{.tpm2-wrapped,tpm2}
