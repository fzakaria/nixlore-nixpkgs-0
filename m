From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 93/93] di: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:19 +0000
Message-ID: <516961.patch.ae1eef038dd2@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/ae1eef038dd2a891baf8b0513da7db7e5adc8080
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/di/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/di/package.nix b/pkgs/by-name/di/di/package.nix
index fe45f1438216..0362e6e376c4 100644
--- a/pkgs/by-name/di/di/package.nix
+++ b/pkgs/by-name/di/di/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   version = "6.2.2.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/diskinfo-di/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/diskinfo-di/di-${version}.tar.gz";
     sha256 = "sha256-Ge7rfrytMGGueBTNrlWTrM+yuyYc4keVpgSigsv8YP4=";
   };
 
