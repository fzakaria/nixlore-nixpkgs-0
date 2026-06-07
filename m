From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ananicy-rules-cachyos: 0-unstable-2026-05-28 -> 0-unstable-2026-06-03
Date: Sun, 07 Jun 2026 13:45:45 +0000
Message-ID: <529137.patch.a1a61892f5f1@nixpkgs.nixlore.dev>
In-Reply-To: <529137@nixpkgs.nixlore.dev>
References: <529137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529137/commits/a1a61892f5f1165a76fbb115ecd3819a621ecdeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy-rules-cachyos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
index adc7bfa4b3ef..b3d263bd6fc8 100644
--- a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
+++ b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ananicy-rules-cachyos";
-  version = "0-unstable-2026-05-28";
+  version = "0-unstable-2026-06-03";
 
   src = fetchFromGitHub {
     owner = "CachyOS";
     repo = "ananicy-rules";
-    rev = "b556fc67b4a648000d0b11092115dd83a3023254";
-    hash = "sha256-cNOY3yqZKYwPkz3EiybuW3e8AomO/pD+SJVFHhUGoSI=";
+    rev = "422e807d3376dc9d07e7acfa82b62b5d62275486";
+    hash = "sha256-wDlAbb9O0I7WXsvQ+xLBPRt+haKJjvCJR56TGRC9auA=";
   };
 
   dontConfigure = true;
