From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pktgen: add stepbrodb to maintainers
Date: Thu, 15 Oct 2026 11:19:38 +0000
Message-ID: <574413.patch.7aa7b1550eff@nixpkgs.nixlore.dev>
In-Reply-To: <574413@nixpkgs.nixlore.dev>
References: <574413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574413/commits/7aa7b1550eff5973f606ed31b7a702e66106507a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c57504fe36dd384cbb77324f670dbace175344e9)
---
 pkgs/by-name/pk/pktgen/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pk/pktgen/package.nix b/pkgs/by-name/pk/pktgen/package.nix
index 21bb364784e3..2084beea66c2 100644
--- a/pkgs/by-name/pk/pktgen/package.nix
+++ b/pkgs/by-name/pk/pktgen/package.nix
@@ -77,6 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://dpdk.org/";
     license = lib.licenses.bsdOriginal;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.abuibrahim ];
+    maintainers = with lib.maintainers; [
+      abuibrahim
+      stepbrobd
+    ];
   };
 })
