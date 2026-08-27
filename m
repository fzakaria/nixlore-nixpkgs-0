From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breitbandmessung: update to electron_43
Date: Thu, 27 Aug 2026 16:32:56 +0000
Message-ID: <557100.patch.bd53c20c08ce@nixpkgs.nixlore.dev>
In-Reply-To: <557100@nixpkgs.nixlore.dev>
References: <557100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557100/commits/bd53c20c08ce3f25d885e80680c2ef39d29b91a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51880e6effcd43730ecea2bbc59ed5b49c86f972)
---
 pkgs/by-name/br/breitbandmessung/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/breitbandmessung/package.nix b/pkgs/by-name/br/breitbandmessung/package.nix
index 9b8e37db0735..c6d8d42378c5 100644
--- a/pkgs/by-name/br/breitbandmessung/package.nix
+++ b/pkgs/by-name/br/breitbandmessung/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   asar,
   dpkg,
-  electron_41,
+  electron_43,
   makeWrapper,
   nixosTests,
   undmg,
@@ -13,7 +13,7 @@
 let
   inherit (stdenv.hostPlatform) system;
 
-  electron = electron_41;
+  electron = electron_43;
 
   sources = import ./sources.nix;
 
