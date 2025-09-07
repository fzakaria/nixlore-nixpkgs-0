From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cosmic: fix descriptions
Date: Sun, 07 Sep 2025 01:53:29 +0000
Message-ID: <440802.patch.aeccb199070a@nixpkgs.nixlore.dev>
In-Reply-To: <440802@nixpkgs.nixlore.dev>
References: <440802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440802/commits/aeccb199070a6c88ecc24b5b420fec1e7043e71e
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/cosmic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 52cb480a7248..50fe98b6bfcf 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -47,9 +47,9 @@ in
 
   options = {
     services.desktopManager.cosmic = {
-      enable = lib.mkEnableOption "Enable the COSMIC desktop environment";
+      enable = lib.mkEnableOption "COSMIC desktop environment";
 
-      showExcludedPkgsWarning = lib.mkEnableOption "Disable the warning for excluding core packages." // {
+      showExcludedPkgsWarning = lib.mkEnableOption "the warning for excluding core packages" // {
         default = true;
       };
 
