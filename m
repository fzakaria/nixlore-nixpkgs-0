From: "darkyzhou" <me@zqy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: add LoongArch64 NCG support for 9.14+
Date: Sun, 23 Aug 2026 19:40:13 +0000
Message-ID: <555835.patch.6de510a6bcbc@nixpkgs.nixlore.dev>
In-Reply-To: <555835@nixpkgs.nixlore.dev>
References: <555835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555835/commits/6de510a6bcbc9dd441a9bb061ecb8d450f1945fc
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-have-ncg.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/ghc/common-have-ncg.nix b/pkgs/development/compilers/ghc/common-have-ncg.nix
index 1b92a0700ac2..ea2a8af23c09 100644
--- a/pkgs/development/compilers/ghc/common-have-ncg.nix
+++ b/pkgs/development/compilers/ghc/common-have-ncg.nix
@@ -12,3 +12,4 @@ stdenv.targetPlatform.isx86
 || (lib.versionAtLeast version "9.2" && stdenv.targetPlatform.isAarch64)
 || (lib.versionAtLeast version "9.6" && stdenv.targetPlatform.isGhcjs)
 || (lib.versionAtLeast version "9.12" && stdenv.targetPlatform.isRiscV64)
+|| (lib.versionAtLeast version "9.14" && stdenv.targetPlatform.isLoongArch64)
