From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: 0.15.2 -> 0.19.2
Date: Thu, 01 Oct 2026 12:25:20 +0000
Message-ID: <569010.patch.dcd39b08ff0d@nixpkgs.nixlore.dev>
In-Reply-To: <569010@nixpkgs.nixlore.dev>
References: <569010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569010/commits/dcd39b08ff0d6319b0cdc69dbab3df2d32213cc0
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/patchelf/blob/0.19.2/ChangeLog.md

Includes the fix for executable corruption when patching after stripping.

Assisted-by: Codex (GPT-6)
---
 pkgs/development/tools/misc/patchelf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 5cf6d8bc502f..260271e221ff 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "patchelf";
-  version = "0.15.2";
+  version = "0.19.2";
 
   src = fetchurl {
     url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+    hash = "sha256-1K2aTlxongkRnOLzCpSw6LT5jHhZASPqIWZeNMaSiAE=";
   };
 
   strictDeps = true;
