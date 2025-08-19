From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zig: remove unused arg
Date: Tue, 19 Aug 2025 13:10:35 +0000
Message-ID: <434988.patch.ac8bce6bc107@nixpkgs.nixlore.dev>
In-Reply-To: <434988@nixpkgs.nixlore.dev>
References: <434988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434988/commits/ac8bce6bc1077185b905b21ef29b4b15540ce2ac
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index a7ad51f83ab5..8d6af23eae29 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -13,10 +13,10 @@
   callPackage,
   version,
   hash,
-  patches ? [ ],
   overrideCC,
   wrapCCWith,
   wrapBintoolsWith,
+  ...
 }@args:
 
 stdenv.mkDerivation (finalAttrs: {
