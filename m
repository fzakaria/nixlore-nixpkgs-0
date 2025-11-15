From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] swift: remove unused parameter darwinMinVersionHook
Date: Sat, 15 Nov 2025 19:34:31 +0000
Message-ID: <462019.patch.d9f34839cae1@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019/commits/d9f34839cae12b3e12383f146f83fb1444cf05b3
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/compiler/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 5bb32d8496cd..51a9e7734479 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -36,7 +36,6 @@
   sigtool,
   DarwinTools,
   apple-sdk_14,
-  darwinMinVersionHook,
 }:
 
 let
