From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criu: add riscv64 support
Date: Sun, 26 Jul 2026 04:02:37 +0000
Message-ID: <545835.patch.064c7fa24f41@nixpkgs.nixlore.dev>
In-Reply-To: <545835@nixpkgs.nixlore.dev>
References: <545835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545835/commits/064c7fa24f416ac23b7e4cedb372f607992f1fb7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89951a73a2306b9a960fc94dbcd963be785ffa6e)
---
 pkgs/by-name/cr/criu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cr/criu/package.nix b/pkgs/by-name/cr/criu/package.nix
index aeb6aed9b409..c5be1cbb6ebd 100644
--- a/pkgs/by-name/cr/criu/package.nix
+++ b/pkgs/by-name/cr/criu/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
         "s390" = "s390";
         "mips" = "mips";
         "loongarch" = "loongarch64";
+        "riscv" = "riscv64";
       };
     in
     [
@@ -147,6 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "armv7l-linux"
       "loongarch64-linux"
+      "riscv64-linux"
     ];
     maintainers = [ lib.maintainers.thoughtpolice ];
   };
