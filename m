From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] xtitle: swap to unlicense
Date: Sat, 04 Oct 2025 14:58:37 +0000
Message-ID: <448555.patch.94e47b1f2271@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/94e47b1f2271285b31f453baf2786dcce386cdef
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtitle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xt/xtitle/package.nix b/pkgs/by-name/xt/xtitle/package.nix
index ec4e3867ad9a..de25b9ab7b2a 100644
--- a/pkgs/by-name/xt/xtitle/package.nix
+++ b/pkgs/by-name/xt/xtitle/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     description = "Outputs X window titles";
     homepage = "https://github.com/baskerville/xtitle";
     maintainers = with maintainers; [ meisternu ];
-    license = "Custom";
+    license = lib.licenses.unlicense;
     platforms = platforms.linux;
     mainProgram = "xtitle";
   };
