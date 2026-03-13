From: "Franta" <64412753+frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bgpdump: fix build
Date: Fri, 13 Mar 2026 13:36:02 +0000
Message-ID: <499558.patch.86a72bd3ec69@nixpkgs.nixlore.dev>
In-Reply-To: <499558@nixpkgs.nixlore.dev>
References: <499558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499558/commits/86a72bd3ec69e47a7d6d44912f24ff5a84173cd4
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bg/bgpdump/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bg/bgpdump/package.nix b/pkgs/by-name/bg/bgpdump/package.nix
index 9a272ffe96fc..44a228c0fac2 100644
--- a/pkgs/by-name/bg/bgpdump/package.nix
+++ b/pkgs/by-name/bg/bgpdump/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Analyze dump files produced by Zebra/Quagga or MRT";
     license = lib.licenses.hpnd;
     maintainers = with lib.maintainers; [ lewo ];
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.unix;
     mainProgram = "bgpdump";
   };
 })
