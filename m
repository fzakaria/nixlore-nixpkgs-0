From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/services.qemuGuest: adopt
Date: Fri, 13 Nov 2026 15:22:01 +0000
Message-ID: <587724.patch.8069b709e7b3@nixpkgs.nixlore.dev>
In-Reply-To: <587724@nixpkgs.nixlore.dev>
References: <587724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587724/commits/8069b709e7b3a3c20b473b71005e5de2433560e5
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-guest-agent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
index aa66f7b682ad..4c04811881d4 100644
--- a/nixos/modules/virtualisation/qemu-guest-agent.nix
+++ b/nixos/modules/virtualisation/qemu-guest-agent.nix
@@ -11,6 +11,7 @@ let
   cfg = config.services.qemuGuest;
 in
 {
+  meta.maintainers = [ lib.maintainers.quantenzitrone ];
 
   options.services.qemuGuest = {
     enable = mkOption {
