From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] fizz: remove obsolete darwinMinVersionHook
Date: Sat, 15 Nov 2025 19:34:22 +0000
Message-ID: <462019.patch.61df7342cfeb@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019/commits/61df7342cfeb9cb9b0d202df0a4038ffec3e7271
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fizz/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 47871e1eb4bf..798c48eec13d 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -13,7 +13,6 @@
   zstd,
   gflags,
   libevent,
-  darwinMinVersionHook,
 
   folly,
   libsodium,
@@ -57,9 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
     gflags
     libevent
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (darwinMinVersionHook "13.3")
   ];
 
   propagatedBuildInputs = [
