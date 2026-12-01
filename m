From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bird2: add stepbrobd to maintainers
Date: Tue, 01 Dec 2026 02:06:05 +0000
Message-ID: <595906.patch.31e88d9b42b5@nixpkgs.nixlore.dev>
In-Reply-To: <595906@nixpkgs.nixlore.dev>
References: <595906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595906/commits/31e88d9b42b5dd332a10feae8c21e288f5129ad0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d590502d0b03b8b65c8f0195e634c4b19b4a10f)
---
 pkgs/by-name/bi/bird2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bird2/package.nix b/pkgs/by-name/bi/bird2/package.nix
index 4dd6052ea05a..a22ac1276c2e 100644
--- a/pkgs/by-name/bi/bird2/package.nix
+++ b/pkgs/by-name/bi/bird2/package.nix
@@ -58,7 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "BIRD Internet Routing Daemon";
     homepage = "https://bird.nic.cz/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ herbetom ];
+    maintainers = with lib.maintainers; [
+      herbetom
+      stepbrobd
+    ];
     platforms = lib.platforms.linux;
   };
 })
