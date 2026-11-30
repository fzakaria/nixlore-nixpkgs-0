From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bird2: add stepbrobd to maintainers
Date: Mon, 30 Nov 2026 19:18:22 +0000
Message-ID: <595742.patch.1d590502d0b0@nixpkgs.nixlore.dev>
In-Reply-To: <595742@nixpkgs.nixlore.dev>
References: <595742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595742/commits/1d590502d0b03b8b65c8f0195e634c4b19b4a10f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
