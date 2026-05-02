From: "Francesco Pompo" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Improve clarity of the declared subnets
Date: Sat, 02 May 2026 15:54:42 +0000
Message-ID: <515902.patch.6fb8d7bb4360@nixpkgs.nixlore.dev>
In-Reply-To: <515902@nixpkgs.nixlore.dev>
References: <515902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515902/commits/6fb8d7bb4360ad9224c3e455f0a94de8563c2d2a
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tor.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
index 081a99eed8d5..840e9fbe708a 100644
--- a/nixos/modules/services/networking/tor.nix
+++ b/nixos/modules/services/networking/tor.nix
@@ -1,6 +1,7 @@
 { lib, config, ... }:
 let
-  # List of subnets that will never be routed through Tor under any circumstance.
+  # List of subnets that aren't routable on the public internet.
+  # https://en.wikipedia.org/wiki/List_of_reserved_IP_addresses
   reservedSubnets = [
     "0.0.0.0/8"
     "10.0.0.0/8"
