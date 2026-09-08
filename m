From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edido: add license
Date: Tue, 08 Sep 2026 18:33:35 +0000
Message-ID: <561365.patch.bb33f2aa4f42@nixpkgs.nixlore.dev>
In-Reply-To: <561365@nixpkgs.nixlore.dev>
References: <561365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561365/commits/bb33f2aa4f42314e91f2294794b964b9445fd229
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edido/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edido/package.nix b/pkgs/by-name/ed/edido/package.nix
index 7a7732a81ca0..f6ccef0d08ac 100644
--- a/pkgs/by-name/ed/edido/package.nix
+++ b/pkgs/by-name/ed/edido/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   writeShellApplication,
   bc,
   diffutils,
@@ -10,7 +11,10 @@
 }:
 writeShellApplication {
   name = "edido";
-  meta.description = "Tool to apply display configuration from `boot.kernelParams`";
+  meta = {
+    description = "Tool to apply display configuration from `boot.kernelParams`";
+    license = lib.licenses.mit;
+  };
   runtimeInputs = [
     diffutils
     findutils
