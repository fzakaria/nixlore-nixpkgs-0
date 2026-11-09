From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tun2proxy: 0.8.6 -> 0.8.7
Date: Mon, 09 Nov 2026 10:02:14 +0000
Message-ID: <585364.patch.e1e441cb61af@nixpkgs.nixlore.dev>
In-Reply-To: <585364@nixpkgs.nixlore.dev>
References: <585364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585364/commits/e1e441cb61af729656901745190a247b1dbf8b38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tun2proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
index a2befc12452a..3deb8cd48e7d 100644
--- a/pkgs/by-name/tu/tun2proxy/package.nix
+++ b/pkgs/by-name/tu/tun2proxy/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tun2proxy";
-  version = "0.8.6";
+  version = "0.8.7";
 
   src = fetchCrate {
     pname = "tun2proxy";
     inherit (finalAttrs) version;
-    hash = "sha256-UeMf110Y8M4mvqtqqU4wlLUsrSN0gM6XugoXC+VCjS0=";
+    hash = "sha256-xbOuA6DTx/FHGTsyEYxU2leWJRpY0RiO7+trz/YV/rs=";
   };
 
-  cargoHash = "sha256-KRKNXOR0QdWNhOUQr4AVKKnbkcqfGVoad6DVECSIcCk=";
+  cargoHash = "sha256-Vzcaxe7mHR3xyBzxD507bJkbUm234l6jVcNlEkMqaVI=";
 
   env.GIT_HASH = "000000000000000000000000000000000000000000000000000";
 
