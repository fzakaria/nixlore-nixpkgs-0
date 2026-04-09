From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-tray-bridge: 0.1.0-unstable-2026-02-16 -> 0-unstable-2026-02-16
Date: Thu, 09 Apr 2026 12:37:52 +0000
Message-ID: <508312.patch.cfbee4633d20@nixpkgs.nixlore.dev>
In-Reply-To: <508312@nixpkgs.nixlore.dev>
References: <508312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508312/commits/cfbee4633d20ffdee095bcb529991372d4857c3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-tray-bridge/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wl-tray-bridge/package.nix b/pkgs/by-name/wl/wl-tray-bridge/package.nix
index e753bbee7f7d..88bd1867ae80 100644
--- a/pkgs/by-name/wl/wl-tray-bridge/package.nix
+++ b/pkgs/by-name/wl/wl-tray-bridge/package.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wl-tray-bridge";
-  version = "0.1.0-unstable-2026-02-16";
+  version = "0-unstable-2026-02-16";
 
   src = fetchFromGitHub {
     owner = "mahkoh";
