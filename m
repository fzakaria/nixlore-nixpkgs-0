From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/strongswan-swanctl: update options for strongswan 6.0.3
Date: Mon, 27 Oct 2025 19:08:36 +0000
Message-ID: <456279.patch.981c7d9cb06c@nixpkgs.nixlore.dev>
In-Reply-To: <456279@nixpkgs.nixlore.dev>
References: <456279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456279/commits/981c7d9cb06c4e7f322c7c18834e30527b9b228e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/strongswan-swanctl/swanctl-params.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
index bcdcfec9fc06..aa99f47acacb 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
@@ -1353,6 +1353,7 @@ in
         netmask = mkCommaSepListParam [ ] "Address or CIDR subnets";
         server = mkCommaSepListParam [ ] "Address or CIDR subnets";
         subnet = mkCommaSepListParam [ ] "Address or CIDR subnets";
+        p_cscf = mkCommaSepListParam [ ] "Address or CIDR subnets";
         split_include = mkCommaSepListParam [ ] "Address or CIDR subnets";
         split_exclude = mkCommaSepListParam [ ] "Address or CIDR subnets";
       }
