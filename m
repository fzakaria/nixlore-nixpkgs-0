From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ananicy-rules-cachyos: 0-unstable-2025-12-28 -> 0-unstable-2026-01-06
Date: Thu, 08 Jan 2026 02:29:09 +0000
Message-ID: <477945.patch.06f8dfa60d8a@nixpkgs.nixlore.dev>
In-Reply-To: <477945@nixpkgs.nixlore.dev>
References: <477945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477945/commits/06f8dfa60d8a41d1bfad2dfd2dbff1ebd0cf6a55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy-rules-cachyos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
index 9c959c10ac93..d61e9093ac69 100644
--- a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
+++ b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ananicy-rules-cachyos";
-  version = "0-unstable-2025-12-28";
+  version = "0-unstable-2026-01-06";
 
   src = fetchFromGitHub {
     owner = "CachyOS";
     repo = "ananicy-rules";
-    rev = "3f1f24c3fc1c15444efd00d5562a37e2d4e06995";
-    hash = "sha256-RXOV8JICxo97T4TPtCr0tfiudHy1Tam7vjP5BDj86bY=";
+    rev = "c3e21cb01a909e5da2828f453ebdc375e2f514ad";
+    hash = "sha256-g/fexBzHzhckCWtzfXOwXqA6LZqTULQ7Bz3OY5fcLcA=";
   };
 
   dontConfigure = true;
