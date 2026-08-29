From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/plymouth-tpm2-totp: add reference to NixOS test
Date: Sat, 29 Aug 2026 13:57:22 +0000
Message-ID: <557700.patch.5b5109b33406@nixpkgs.nixlore.dev>
In-Reply-To: <557700@nixpkgs.nixlore.dev>
References: <557700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557700/commits/5b5109b33406056e475b1b4149755d180a02aefd
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

making it easier to identify corresponding NixOS test easier
(comparable to the passthru.tests attribute supported in pkgs)
---
 nixos/modules/system/boot/plymouth-tpm2-totp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/plymouth-tpm2-totp.nix b/nixos/modules/system/boot/plymouth-tpm2-totp.nix
index 2c688f82c6c2..751ad007677b 100644
--- a/nixos/modules/system/boot/plymouth-tpm2-totp.nix
+++ b/nixos/modules/system/boot/plymouth-tpm2-totp.nix
@@ -20,6 +20,7 @@ in
   meta = {
     maintainers = with lib.maintainers; [ majiir ];
     doc = ./plymouth-tpm2-totp.md;
+    # tested by nixosTests.tpm2-totp.plymouth
   };
 
   config = lib.mkIf cfg.enable {
