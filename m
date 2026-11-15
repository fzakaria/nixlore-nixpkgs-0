From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/pihole: fix typo (double `src`)
Date: Sun, 15 Nov 2026 13:56:56 +0000
Message-ID: <588606.patch.e9a22ff51877@nixpkgs.nixlore.dev>
In-Reply-To: <588606@nixpkgs.nixlore.dev>
References: <588606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588606/commits/e9a22ff51877609d055aed318bad0ec249c1157b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pihole-ftl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index fbdac1500794..a5c22bd97608 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -507,7 +507,7 @@ in
       };
 
       "pihole/versions".text = ''
-        CORE_VERSION=${cfg.piholePackage.src.src.tag}
+        CORE_VERSION=${cfg.piholePackage.src.tag}
         FTL_VERSION=${cfg.package.src.tag}
       '';
     };
