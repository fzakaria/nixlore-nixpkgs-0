From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rust: add powerpc-linux as a target platform
Date: Tue, 26 Aug 2025 13:29:58 +0000
Message-ID: <437113.patch.d228fe86f62d@nixpkgs.nixlore.dev>
In-Reply-To: <437113@nixpkgs.nixlore.dev>
References: <437113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437113/commits/d228fe86f62dae1a1b3023361172c4bc0f39ce84
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/binary.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index c504e4400612..da5f9b36a4d7 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -89,6 +89,7 @@ rec {
         "armv7l-linux"
         "i686-linux"
         "loongarch64-linux"
+        "powerpc-linux"
         "powerpc64-linux"
         "powerpc64le-linux"
         "riscv64-linux"
