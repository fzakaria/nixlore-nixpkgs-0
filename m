From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] nixos/systemd: nixfmt
Date: Thu, 08 Oct 2026 18:10:43 +0000
Message-ID: <571813.patch.3a274436ba69@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/3a274436ba6971de4bded7f7b6a038b1a714bd03
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 728b9777a545..c52779595d7b 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -259,7 +259,7 @@ in
 
   options.systemd = {
 
-    package = mkPackageOption pkgs "systemd" {} // {
+    package = mkPackageOption pkgs "systemd" { } // {
       # HORRIBLE HACK
       # Put back the patch that completely broke most networkd setups.
       # This needs to be reverted and either reinstated in the package
