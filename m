From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] yosys-synlig: mark as broken
Date: Sun, 19 Oct 2025 17:08:40 +0000
Message-ID: <453562.patch.331ce73b6acb@nixpkgs.nixlore.dev>
In-Reply-To: <453562@nixpkgs.nixlore.dev>
References: <453562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453562/commits/331ce73b6acb24b40bf712d39783e4b47ea569e6
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/yosys/plugins/synlig.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/yosys/plugins/synlig.nix b/pkgs/development/compilers/yosys/plugins/synlig.nix
index c596835ecb56..479ddc8ff627 100644
--- a/pkgs/development/compilers/yosys/plugins/synlig.nix
+++ b/pkgs/development/compilers/yosys/plugins/synlig.nix
@@ -87,5 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hzeller ];
     platforms = lib.platforms.all;
+    broken = true; # expected headers not found in yosys 0.58
   };
 })
