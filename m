From: "mytagssma" <161827049+mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] btop: specifically_just_for_intel_gpu
Date: Mon, 29 Dec 2025 01:37:11 +0000
Message-ID: <474935.patch.50a89c8b8ff0@nixpkgs.nixlore.dev>
In-Reply-To: <474935@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935/commits/50a89c8b8ff0b08b1d062d0140031fbf90bf3925
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 nixos/modules/programs/btop.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/btop.nix b/nixos/modules/programs/btop.nix
index b27efb5bafe5..815013cd8eb1 100644
--- a/nixos/modules/programs/btop.nix
+++ b/nixos/modules/programs/btop.nix
@@ -11,7 +11,7 @@ in
 {
   options = {
     programs.btop = {
-      enable = lib.mkEnableOption "a setcap wrapper for btop";
+      enable = lib.mkEnableOption "a setcap wrapper for btop that fixes CPU wattage and Intel GPU usage";
     };
   };
 
