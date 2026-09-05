From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] check: use sri hash
Date: Sat, 05 Sep 2026 11:06:30 +0000
Message-ID: <560163.patch.428e49993f70@nixpkgs.nixlore.dev>
In-Reply-To: <560163@nixpkgs.nixlore.dev>
References: <560163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560163/commits/428e49993f70b2a093ebe103e068da265bc67578
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/check/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/check/package.nix b/pkgs/by-name/ch/check/package.nix
index 9177f9540137..61697e214154 100644
--- a/pkgs/by-name/ch/check/package.nix
+++ b/pkgs/by-name/ch/check/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/libcheck/check/releases/download/${finalAttrs.version}/check-${finalAttrs.version}.tar.gz";
-    sha256 = "02m25y9m46pb6n46s51av62kpd936lkfv3b13kfpckgvmh5lxpm8";
+    hash = "sha256-qN5OC6z7TXbdHGGN7SY1I7U7hdkqFG2INesaUpMvogo=";
   };
 
   # fortify breaks the libcompat vsnprintf implementation
