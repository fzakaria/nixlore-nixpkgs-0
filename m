From: "Florian Bauer" <florian@fsrv.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/lldpd: add fsrv-xyz to maintainers
Date: Fri, 30 Oct 2026 09:22:34 +0000
Message-ID: <580893.patch.337b8ebc40df@nixpkgs.nixlore.dev>
In-Reply-To: <580893@nixpkgs.nixlore.dev>
References: <580893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580893/commits/337b8ebc40dfb9170bea86c32a8456d3c8d9230e
X-GitHub-Login: fsrv-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/lldpd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/lldpd.nix b/nixos/modules/services/networking/lldpd.nix
index 7c030728f4fe..99f6803e7254 100644
--- a/nixos/modules/services/networking/lldpd.nix
+++ b/nixos/modules/services/networking/lldpd.nix
@@ -10,6 +10,8 @@ let
 in
 
 {
+  meta.maintainers = with lib.maintainers; [ fsrv-xyz ];
+
   options.services.lldpd = {
     enable = lib.mkEnableOption "Link Layer Discovery Protocol Daemon";
 
