From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixosTests.scx: add production ready schedulers
Date: Tue, 26 Aug 2025 16:05:57 +0000
Message-ID: <437169.patch.c9d511834328@nixpkgs.nixlore.dev>
In-Reply-To: <437169@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169/commits/c9d511834328943bd1bc8ad8d8524fd571084d61
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/scx/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
index 67627d0ed3e3..11034d575633 100644
--- a/nixos/tests/scx/default.nix
+++ b/nixos/tests/scx/default.nix
@@ -13,10 +13,16 @@
     specialisation = {
       bpfland.configuration.services.scx.scheduler = "scx_bpfland";
       central.configuration.services.scx.scheduler = "scx_central";
+      cosmos.configuration.services.scx.scheduler = "scx_cosmos";
+      flash.configuration.services.scx.scheduler = "scx_flash";
+      flatcg.configuration.services.scx.scheduler = "scx_flatcg";
       lavd.configuration.services.scx.scheduler = "scx_lavd";
+      nest.configuration.services.scx.scheduler = "scx_nest";
+      p2dq.configuration.services.scx.scheduler = "scx_p2dq";
       rlfifo.configuration.services.scx.scheduler = "scx_rlfifo";
       rustland.configuration.services.scx.scheduler = "scx_rustland";
       rusty.configuration.services.scx.scheduler = "scx_rusty";
+      simple.configuration.services.scx.scheduler = "scx_simple";
     };
   };
 
@@ -24,10 +30,16 @@
     specialisation = [
       "bpfland",
       "central",
+      "cosmos",
+      "flash",
+      "flatcg",
       "lavd",
+      "nest",
+      "p2dq",
       "rlfifo",
       "rustland",
-      "rusty"
+      "rusty",
+      "simple"
     ]
 
     def activate_specialisation(name: str):
