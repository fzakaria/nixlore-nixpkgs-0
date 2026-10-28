From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tun2proxy: 0.8.5 -> 0.8.6
Date: Wed, 28 Oct 2026 09:07:23 +0000
Message-ID: <579976.patch.8b790d316695@nixpkgs.nixlore.dev>
In-Reply-To: <579976@nixpkgs.nixlore.dev>
References: <579976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579976/commits/8b790d316695ab92587409e346cd4805d8994c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tun2proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
index 99daeb033347..a2befc12452a 100644
--- a/pkgs/by-name/tu/tun2proxy/package.nix
+++ b/pkgs/by-name/tu/tun2proxy/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tun2proxy";
-  version = "0.8.5";
+  version = "0.8.6";
 
   src = fetchCrate {
     pname = "tun2proxy";
     inherit (finalAttrs) version;
-    hash = "sha256-RUmDCLJkeJX/8k2HVAkZaom3xKRtYF8KY0I15jJHyEs=";
+    hash = "sha256-UeMf110Y8M4mvqtqqU4wlLUsrSN0gM6XugoXC+VCjS0=";
   };
 
-  cargoHash = "sha256-nYEiTt7535H/OHbxhXrhAATopSHy5fS73+1mjmQd3bk=";
+  cargoHash = "sha256-KRKNXOR0QdWNhOUQr4AVKKnbkcqfGVoad6DVECSIcCk=";
 
   env.GIT_HASH = "000000000000000000000000000000000000000000000000000";
 
