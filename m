From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] httraqt: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:29 +0000
Message-ID: <498095.patch.ee1075ad1b16@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/ee1075ad1b1681daa89a0b1e8944d4c2b9d5bae2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httraqt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/httraqt/package.nix b/pkgs/by-name/ht/httraqt/package.nix
index 4accd79bbaf8..2fa8c35f1194 100644
--- a/pkgs/by-name/ht/httraqt/package.nix
+++ b/pkgs/by-name/ht/httraqt/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.4.11";
 
   src = fetchurl {
-    url = "mirror://sourceforge/httraqt/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://sourceforge/httraqt/httraqt-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-HfnUlJifpzWiP1rb+Kn3I/H6nYBeEB6cXVI5pu28K5E=";
   };
 
