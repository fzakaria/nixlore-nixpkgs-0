From: "Rane" <rane+git@junkyard.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xen: Remove redundant kernel modules
Date: Sun, 28 Dec 2025 08:55:58 +0000
Message-ID: <474748.patch.43ee30d5acc3@nixpkgs.nixlore.dev>
In-Reply-To: <474748@nixpkgs.nixlore.dev>
References: <474748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474748/commits/43ee30d5acc391d1eff367449c91b7bbbd5a70e6
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/xen-dom0.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index ba4b92779197..92e40f77b82a 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -720,15 +720,6 @@ in
         "xen-blkback"
         "xen-netback"
         "xen-pciback"
-        "evtchn"
-        "gntdev"
-        "netbk"
-        "blkbk"
-        "xen-scsibk"
-        "usbbk"
-        "pciback"
-        "xen-acpi-processor"
-        "blktap2"
         "tun"
         "netxen_nic"
         "xen_wdt"
