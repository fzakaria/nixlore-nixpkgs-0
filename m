From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] groonga: build stem token filter
Date: Thu, 24 Sep 2026 08:03:27 +0000
Message-ID: <566413.patch.24d2b721cc26@nixpkgs.nixlore.dev>
In-Reply-To: <566413@nixpkgs.nixlore.dev>
References: <566413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566413/commits/24d2b721cc26e54378864b935cd0134ab7cdbad2
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/gr/groonga/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/groonga/package.nix b/pkgs/by-name/gr/groonga/package.nix
index added20f479e..51dd2acc0476 100644
--- a/pkgs/by-name/gr/groonga/package.nix
+++ b/pkgs/by-name/gr/groonga/package.nix
@@ -4,6 +4,7 @@
   cmake,
   fetchurl,
   kytea,
+  libstemmer,
   msgpack-c,
   mecab,
   pkg-config,
@@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
     mecab
     kytea
+    libstemmer
     msgpack-c
   ]
   ++ lib.optionals lz4Support [
