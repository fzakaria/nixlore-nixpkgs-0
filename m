From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnbd: remove unused fuse
Date: Mon, 20 Jul 2026 10:49:30 +0000
Message-ID: <543809.patch.7f9d0310c08c@nixpkgs.nixlore.dev>
In-Reply-To: <543809@nixpkgs.nixlore.dev>
References: <543809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543809/commits/7f9d0310c08c549c750f16994e8221df3b81981a
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnbd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libnbd/package.nix b/pkgs/by-name/li/libnbd/package.nix
index f16c78c48c10..ce9602bb72ab 100644
--- a/pkgs/by-name/li/libnbd/package.nix
+++ b/pkgs/by-name/li/libnbd/package.nix
@@ -10,7 +10,6 @@
   ocamlPackages,
   python3,
   libxml2,
-  fuse,
   fuse3,
   gnutls,
   autoreconfHook,
@@ -41,7 +40,6 @@ stdenv.mkDerivation rec {
   );
 
   buildInputs = [
-    fuse
     fuse3
     gnutls
     libxml2
