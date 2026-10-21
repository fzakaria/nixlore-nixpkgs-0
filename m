From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] game-music-emu: enable strictDeps
Date: Wed, 21 Oct 2026 22:17:48 +0000
Message-ID: <577064.patch.c95b40f47518@nixpkgs.nixlore.dev>
In-Reply-To: <577064@nixpkgs.nixlore.dev>
References: <577064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577064/commits/c95b40f47518537fae535315bf160fed2a69b5c2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/game-music-emu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
index f660fde43654..6a69d9184cd6 100644
--- a/pkgs/by-name/ga/game-music-emu/package.nix
+++ b/pkgs/by-name/ga/game-music-emu/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ zlib ];
 
+  strictDeps = true;
+
   # It used to reference it, in the past, but thanks to the postFixup hook, now
   # it doesn't.
   disallowedReferences = [ stdenv.cc.cc ];
