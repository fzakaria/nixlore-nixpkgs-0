From: "fernvenue" <git@fernvenue.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wg-ddns: add fernvenue as maintainer
Date: Sat, 11 Jul 2026 08:01:16 +0000
Message-ID: <540662.patch.33b55146e83a@nixpkgs.nixlore.dev>
In-Reply-To: <540662@nixpkgs.nixlore.dev>
References: <540662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540662/commits/33b55146e83a21dc5a0a4f75fd6569eec6c084ce
X-GitHub-Login: fernvenue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wg-ddns/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wg/wg-ddns/package.nix b/pkgs/by-name/wg/wg-ddns/package.nix
index 5c34fdf41eae..28c72055b8f5 100644
--- a/pkgs/by-name/wg/wg-ddns/package.nix
+++ b/pkgs/by-name/wg/wg-ddns/package.nix
@@ -21,7 +21,10 @@ buildGoModule (finalAttrs: {
     description = "Lightweight tool that provides DDNS dynamic DNS support for WireGuard";
     homepage = "https://github.com/fernvenue/wg-ddns";
     license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.bdim404 ];
+    maintainers = [
+      lib.maintainers.fernvenue
+      lib.maintainers.bdim404
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "wg-ddns";
   };
