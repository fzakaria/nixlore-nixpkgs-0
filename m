From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl8821ce: 0-unstable-2025-10-13 -> 0-unstable-2026-07-15
Date: Tue, 21 Jul 2026 09:23:21 +0000
Message-ID: <544107.patch.94e9ce8d2e1b@nixpkgs.nixlore.dev>
In-Reply-To: <544107@nixpkgs.nixlore.dev>
References: <544107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544107/commits/94e9ce8d2e1b7a80a29edeb246d802eacfc88289
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8821ce/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
index e7768683ed7e..0242782b8083 100644
--- a/pkgs/os-specific/linux/rtl8821ce/default.nix
+++ b/pkgs/os-specific/linux/rtl8821ce/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtl8821ce";
-  version = "0-unstable-2025-10-13";
+  version = "0-unstable-2026-07-15";
 
   src = fetchFromGitHub {
     owner = "tomaspinho";
     repo = "rtl8821ce";
-    rev = "4e6b887f0d8c4091a4df9da9fcead9a8294b41ad";
-    hash = "sha256-fY0j6VzwAIsD62+snAWfIgGXcwne0mOwIE/Yh25lwTY=";
+    rev = "2c1684a8839df13b70d13f609528218eef95c28e";
+    hash = "sha256-XHsOGPXiLSmYWJ+9x6GL7jUeebh5m6odUjbVC4rf2xg=";
   };
 
   hardeningDisable = [ "pic" ];
