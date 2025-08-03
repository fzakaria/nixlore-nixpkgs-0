From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rust: add riscv32-none target platform
Date: Sun, 03 Aug 2025 11:47:35 +0000
Message-ID: <430610.patch.e58e0e8cfb1a@nixpkgs.nixlore.dev>
In-Reply-To: <430610@nixpkgs.nixlore.dev>
References: <430610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430610/commits/e58e0e8cfb1aab48dcbcaa9bb288311c4d8ee79a
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/binary.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 5e0e8a633ba2..f540e775dfd9 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -118,6 +118,7 @@ rec {
         "armv6l-netbsd"
         "mipsel-netbsd"
         "riscv64-netbsd"
+        "riscv32-none"
         "x86_64-redox"
         "wasm32-wasi"
       ];
