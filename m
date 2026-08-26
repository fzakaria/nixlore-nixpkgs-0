From: "Rajveer Singh" <168363474+SINGH-RAJVEER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/by-name/ni/nixbox/package.nix
Date: Wed, 26 Aug 2026 08:25:15 +0000
Message-ID: <556671.patch.03e1a40078d2@nixpkgs.nixlore.dev>
In-Reply-To: <556671@nixpkgs.nixlore.dev>
References: <556671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556671/commits/03e1a40078d29c8d21b3934cb72794599b5f7aa1
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/ni/nixbox/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ni/nixbox/package.nix b/pkgs/by-name/ni/nixbox/package.nix
index 4bb6224bc235..8307ca9fd647 100644
--- a/pkgs/by-name/ni/nixbox/package.nix
+++ b/pkgs/by-name/ni/nixbox/package.nix
@@ -24,5 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with maintainers; [ rajveer ];
     mainProgram = "nixbox";
     platforms = platforms.linux;
+  meta = {
+    description = "TUI package manager for NixOS that wires selections into your flake + home-manager config";
+    homepage = "https://github.com/SINGH-RAJVEER/nix-box";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rajveer ];
+    mainProgram = "nixbox";
+    platforms = lib.platforms.linux;
   };
 }
