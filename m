From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irqbalance: set `mainProgram`
Date: Sun, 07 Sep 2025 11:48:23 +0000
Message-ID: <440903.patch.3f8f9b1b8520@nixpkgs.nixlore.dev>
In-Reply-To: <440903@nixpkgs.nixlore.dev>
References: <440903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440903/commits/3f8f9b1b852093e09687af04ce9c0df258b5e984
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irqbalance/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ir/irqbalance/package.nix b/pkgs/by-name/ir/irqbalance/package.nix
index c08ce227b29e..acea2ce20da7 100644
--- a/pkgs/by-name/ir/irqbalance/package.nix
+++ b/pkgs/by-name/ir/irqbalance/package.nix
@@ -60,5 +60,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ moni ];
+    mainProgram = "irqbalance";
   };
 }
