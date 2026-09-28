From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] arrow-cpp: fix build
Date: Mon, 28 Sep 2026 12:54:01 +0000
Message-ID: <567863.patch.8c79562ded29@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/8c79562ded29e9dbee9345995df9586ac0f50e1d
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 22987c23cce0..dd34b8b68182 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -143,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       # apache-orc looks for things in caps
       LZ4_HOME = lz4;
-      PROTOBUF_HOME = protobuf;
+      PROTOBUF_HOME = protobuf.full;
       SNAPPY_HOME = snappy.dev;
       ZSTD_HOME = zstd.dev;
       ARROW_TEST_DATA = "${arrow-testing}/data";
