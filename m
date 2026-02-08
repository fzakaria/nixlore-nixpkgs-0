From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/programs/fish: enable documentation.man.cache.generateAtRuntime by default
Date: Sun, 08 Feb 2026 16:49:03 +0000
Message-ID: <488395.patch.8a81ac8bdd07@nixpkgs.nixlore.dev>
In-Reply-To: <488395@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395/commits/8a81ac8bdd078a39feb0379cc9ef3d753aaf9bca
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 39b715369bb6..13c00237906e 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -170,6 +170,7 @@ in
 
     # Required for man completions
     documentation.man.cache.enable = lib.mkDefault true;
+    documentation.man.cache.generateAtRuntime = lib.mkDefault true;
 
     environment = lib.mkMerge [
       (lib.mkIf cfg.useBabelfish {
