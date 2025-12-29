From: "mytagssma" <161827049+mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] btop: added proper description
Date: Mon, 29 Dec 2025 01:37:15 +0000
Message-ID: <474935.patch.5397fa992814@nixpkgs.nixlore.dev>
In-Reply-To: <474935@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935/commits/5397fa992814d6f08950039f35742de645ecef54
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/btop.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/btop.nix b/nixos/modules/programs/btop.nix
index 43392e3a92cf..df93ca878d6c 100644
--- a/nixos/modules/programs/btop.nix
+++ b/nixos/modules/programs/btop.nix
@@ -11,8 +11,8 @@ in
 {
   options = {
     programs.btop = {
-      enable = lib.mkEnableOption "a setcap wrapper for btop";
-      package = lib.mkPackageOption pkgs "btop" { extraDescription = "can use btop-cuda or btop-rocm"; };
+      enable = lib.mkEnableOption "Weather to enable setcap wrapper for btop , needed to show usage for intel GPUs.";
+      package = lib.mkPackageOption pkgs "btop" { extraDescription = "The btop package to use."; };
     };
   };
 
