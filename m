From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.scx: add missing rustscheds
Date: Sat, 04 Jul 2026 12:25:27 +0000
Message-ID: <538359.patch.22ded46682c1@nixpkgs.nixlore.dev>
In-Reply-To: <538359@nixpkgs.nixlore.dev>
References: <538359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538359/commits/22ded46682c17e2a9b1091b3fa2252e0143897cd
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`scx_layered` and `scx_mitosis` are excluded as they both require a
config to be run.
---
 nixos/tests/scx/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
index d765159604fb..41c7b84c90b7 100644
--- a/nixos/tests/scx/default.nix
+++ b/nixos/tests/scx/default.nix
@@ -13,13 +13,19 @@
     specialisation = {
       beerland.configuration.services.scx.scheduler = "scx_beerland";
       bpfland.configuration.services.scx.scheduler = "scx_bpfland";
+      cake.configuration.services.scx.scheduler = "scx_cake";
+      chaos.configuration.services.scx.scheduler = "scx_chaos";
       cosmos.configuration.services.scx.scheduler = "scx_cosmos";
       flash.configuration.services.scx.scheduler = "scx_flash";
+      flow.configuration.services.scx.scheduler = "scx_flow";
+      forge.configuration.services.scx.scheduler = "scx_forge";
       lavd.configuration.services.scx.scheduler = "scx_lavd";
       p2dq.configuration.services.scx.scheduler = "scx_p2dq";
+      pandemonium.configuration.services.scx.scheduler = "scx_pandemonium";
       rlfifo.configuration.services.scx.scheduler = "scx_rlfifo";
       rustland.configuration.services.scx.scheduler = "scx_rustland";
       rusty.configuration.services.scx.scheduler = "scx_rusty";
+      tickless.configuration.services.scx.scheduler = "scx_tickless";
     };
   };
 
@@ -27,13 +33,19 @@
     specialisation = [
       "beerland",
       "bpfland",
+      "cake",
+      "chaos",
       "cosmos",
       "flash",
+      "flow",
+      "forge",
       "lavd",
       "p2dq",
+      "pandemonium",
       "rlfifo",
       "rustland",
       "rusty",
+      "tickless",
     ]
 
     def activate_specialisation(name: str):
