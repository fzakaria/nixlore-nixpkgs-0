From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] triton-llvm: remove unused git dependency
Date: Thu, 31 Jul 2025 00:43:59 +0000
Message-ID: <429719.patch.8ae532aabfef@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/8ae532aabfef284af0dbe56e37d795593357c34c
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only used to determine version, which doesn't work with
a tarball download anyway.
---
 pkgs/by-name/tr/triton-llvm/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index 6b2b99aa0264..dccab097dc16 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -6,7 +6,6 @@
   pkg-config,
   cmake,
   ninja,
-  git,
   libxml2,
   libxcrypt,
   libedit,
@@ -90,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
       pkg-config
       cmake
       ninja
-      git
       python
     ]
     ++ lib.optionals (buildDocs || buildMan) [
