From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gambatte: 0-unstable-2026-11-20 -> 0-unstable-2026-11-27
Date: Fri, 04 Dec 2026 17:06:24 +0000
Message-ID: <597567.patch.357ecf7fef46@nixpkgs.nixlore.dev>
In-Reply-To: <597567@nixpkgs.nixlore.dev>
References: <597567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597567/commits/357ecf7fef46f60ad3663b5fa37aeae76cbd15b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gambatte.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
index 98b274760a44..00290fdfbc86 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gambatte";
-  version = "0-unstable-2026-11-20";
+  version = "0-unstable-2026-11-27";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gambatte-libretro";
-    rev = "138bcbbf311300a271896bf93a76370c72cab339";
-    hash = "sha256-h/50aUT5lejjS6+6xY2gjktV9Ix6MD2KqQaebajbpwM=";
+    rev = "b14881d382d251c75dcf465ccc9e0f1e1bb39ca9";
+    hash = "sha256-Yv6mnNRooUbvj48AoOEA5hHkossgWiDLhbQKCko28AY=";
   };
 
   meta = {
