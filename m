From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscalesd: 0.4.0 -> 0.5.0
Date: Thu, 25 Dec 2025 02:25:09 +0000
Message-ID: <473984.patch.bfb3ceb31561@nixpkgs.nixlore.dev>
In-Reply-To: <473984@nixpkgs.nixlore.dev>
References: <473984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473984/commits/bfb3ceb31561405729334efb18cdd3bf60f8032a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscalesd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailscalesd/package.nix b/pkgs/by-name/ta/tailscalesd/package.nix
index 07efa2db98d2..664f4dec57a2 100644
--- a/pkgs/by-name/ta/tailscalesd/package.nix
+++ b/pkgs/by-name/ta/tailscalesd/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "tailscalesd";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "cfunkhouser";
     repo = "tailscalesd";
     rev = "v${version}";
-    hash = "sha256-avGgkGgzeupZwqRPT1juRyTs6udpefTI0W0rqmvhwk0=";
+    hash = "sha256-FaM2kr3fBC1R2Kgvf5xz4zAw8JQGOmN3fQhHayB/Zs0=";
   };
 
-  vendorHash = "sha256-DowF+3eTe+bC3wqfIznCaLwcl42vRyEzFCbMRZffZS8=";
+  vendorHash = "sha256-/nmX0Zqwda5LRC9cmLneU1NJa/VL8vgG284BtjiNTbE=";
 
   meta = {
     description = "Prometheus Service Discovery for Tailscale";
