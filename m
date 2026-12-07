From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/51] meli: pin to nettle_3
Date: Mon, 07 Dec 2026 22:58:09 +0000
Message-ID: <598990.patch.d56fcdde9311@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/d56fcdde9311648282b1aac154dddda12d5f0f09
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meli/package.nix b/pkgs/by-name/me/meli/package.nix
index 9032a7f66bf3..4f435aeadbe1 100644
--- a/pkgs/by-name/me/meli/package.nix
+++ b/pkgs/by-name/me/meli/package.nix
@@ -18,7 +18,7 @@
   openssl,
   dbus,
   sqlite,
-  nettle,
+  nettle_3,
 
   # runtime deps
   gpgme,
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage rec {
     openssl
     dbus
     sqlite
-    nettle
+    nettle_3 # nettle-sys crate does not support nettle 4, https://git.meli-email.org/meli/meli/src/commit/0054c817de8f7e8c2787df3cd0b52fe56b92df14/melib/Cargo.toml#L72
   ];
 
   nativeCheckInputs = [
