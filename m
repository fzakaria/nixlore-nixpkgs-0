From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] m17n_db: enable structuredAttrs
Date: Thu, 26 Nov 2026 20:35:28 +0000
Message-ID: <593825.patch.c7da1dade2f9@nixpkgs.nixlore.dev>
In-Reply-To: <593825@nixpkgs.nixlore.dev>
References: <593825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593825/commits/c7da1dade2f9a35410007c1e36ce0b474227ad2a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m17n_db/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/m1/m17n_db/package.nix b/pkgs/by-name/m1/m17n_db/package.nix
index bb767b2c83a2..b418c4b7c92d 100644
--- a/pkgs/by-name/m1/m17n_db/package.nix
+++ b/pkgs/by-name/m1/m17n_db/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--with-charmaps=${stdenv.cc.libc}/share/i18n/charmaps" ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.nongnu.org/m17n/";
     description = "Multilingual text processing library (database)";
