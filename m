From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-bootstrap-tools-cross: add powerpc-unknown-linux-gnu
Date: Sun, 12 Oct 2025 16:06:19 +0000
Message-ID: <451381.patch.0d6403530a5d@nixpkgs.nixlore.dev>
In-Reply-To: <451381@nixpkgs.nixlore.dev>
References: <451381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451381/commits/0d6403530a5d74bb9bde68757eaf1909281dfa98
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 09e29f081b39..01fc8bacd538 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -32,6 +32,7 @@ lib.mapAttrs (n: make) (
     mipsel-unknown-linux-gnu = mipsel-linux-gnu;
     mips64el-unknown-linux-gnuabin32 = mips64el-linux-gnuabin32;
     mips64el-unknown-linux-gnuabi64 = mips64el-linux-gnuabi64;
+    powerpc-unknown-linux-gnu = ppc32;
     powerpc64-unknown-linux-gnuabielfv1 = ppc64-elfv1;
     powerpc64-unknown-linux-gnuabielfv2 = ppc64-elfv2;
     powerpc64le-unknown-linux-gnu = powernv;
