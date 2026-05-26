From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/firewall: use warning box if option only works with nft
Date: Tue, 26 May 2026 10:33:08 +0000
Message-ID: <524405.patch.53c827a7812b@nixpkgs.nixlore.dev>
In-Reply-To: <524405@nixpkgs.nixlore.dev>
References: <524405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524405/commits/53c827a7812bcca30fa703ef114c8120161b90d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall-nftables.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index 2b38a23eb6b9..b442738288c3 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -29,7 +29,9 @@ in
           Additional nftables rules to be appended to the input-allow
           chain.
 
+          ::: {.warning}
           This option only works with the nftables based firewall.
+          :::
         '';
       };
 
@@ -41,7 +43,9 @@ in
           Additional nftables rules to be appended to the forward-allow
           chain.
 
+          ::: {.warning}
           This option only works with the nftables based firewall.
+          :::
         '';
       };
 
@@ -53,7 +57,9 @@ in
           Additional nftables rules to be appended to the rpfilter-allow
           chain.
 
+          ::: {.warning}
           This option only works with the nftables based firewall.
+          :::
         '';
       };
 
@@ -68,7 +74,9 @@ in
         description = ''
           Additional definitions prepended to the `nixos-fw` inet table.
 
+          ::: {.warning}
           This option only works with the nftables based firewall.
+          :::
         '';
       };
     };
