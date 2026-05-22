From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uif2iso: fix compilation (use gcc14)
Date: Fri, 22 May 2026 13:46:32 +0000
Message-ID: <523044.patch.99a20767c754@nixpkgs.nixlore.dev>
In-Reply-To: <523044@nixpkgs.nixlore.dev>
References: <523044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523044/commits/99a20767c754bc71b9004daeb37cac9d51e78064
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ui/uif2iso/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ui/uif2iso/package.nix b/pkgs/by-name/ui/uif2iso/package.nix
index fd58c3c0a4b5..5406a5e23949 100644
--- a/pkgs/by-name/ui/uif2iso/package.nix
+++ b/pkgs/by-name/ui/uif2iso/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  gcc14Stdenv,
   fetchurl,
   fetchpatch,
   unzip,
@@ -8,7 +8,7 @@
   versionCheckHook,
 }:
 
-stdenv.mkDerivation {
+gcc14Stdenv.mkDerivation {
   pname = "uif2iso";
   version = "0.1.7c";
 
