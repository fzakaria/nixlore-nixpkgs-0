From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-bootstrap-tools-cross: add powerpc64le-unknown-linux-musl
Date: Wed, 04 Feb 2026 02:44:22 +0000
Message-ID: <486804.patch.393cf2741051@nixpkgs.nixlore.dev>
In-Reply-To: <486804@nixpkgs.nixlore.dev>
References: <486804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486804/commits/393cf27410517e3fb781e141c7d24a3053571e90
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 09e29f081b39..6f13a810d8f9 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -42,6 +42,7 @@ lib.mapAttrs (n: make) (
     # musl
     aarch64-unknown-linux-musl = aarch64-multiplatform-musl;
     armv6l-unknown-linux-musleabihf = muslpi;
+    powerpc64le-unknown-linux-musl = musl-power;
     riscv64-unknown-linux-musl = riscv64-musl;
     x86_64-unknown-linux-musl = musl64;
   }
