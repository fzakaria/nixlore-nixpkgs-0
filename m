From: =?utf-8?q?Dobri=C8=99an_Rare=C8=99_Florin?= <rares.dobrisan+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/rtl-tcp: init module
Date: Thu, 27 Aug 2026 14:25:58 +0000
Message-ID: <557069.patch.e893a042bbda@nixpkgs.nixlore.dev>
In-Reply-To: <557069@nixpkgs.nixlore.dev>
References: <557069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557069/commits/e893a042bbda6f9e7c2659cb3d83909f386fdfc2
X-GitHub-Login: The-Bober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/rtl-tcp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/rtl-tcp.nix b/nixos/modules/services/hardware/rtl-tcp.nix
index 965b915223b7..e7f3b223ef2f 100644
--- a/nixos/modules/services/hardware/rtl-tcp.nix
+++ b/nixos/modules/services/hardware/rtl-tcp.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
