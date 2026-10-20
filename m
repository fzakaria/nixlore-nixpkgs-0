From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miru: 0.12.0 -> 0.13.0
Date: Tue, 20 Oct 2026 08:34:27 +0000
Message-ID: <576291.patch.357eae5042ee@nixpkgs.nixlore.dev>
In-Reply-To: <576291@nixpkgs.nixlore.dev>
References: <576291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576291/commits/357eae5042eec110ebc5f789101dd106d729e5f1
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miru/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
index eb46b4ca2501..ca784d31c08f 100644
--- a/pkgs/by-name/mi/miru/package.nix
+++ b/pkgs/by-name/mi/miru/package.nix
@@ -10,12 +10,14 @@
   wayland-protocols,
   libffi,
   libGL,
+  libpng,
+  libnotify,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miru";
-  version = "0.12.0";
+  version = "0.13.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -24,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Vaishnav-Sabari-Girish";
     repo = "miru";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7bljx2sUXD/Bkj5Ubtf8P5HDpDxnrZvBB8arE2ol0AY=";
+    hash = "sha256-Jua0uuI4eQrS1O8RGsaxwiQz6C+DTGwwuF2JquT0uMk=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-protocols
     libffi
     libGL
+    libpng
+    libnotify
   ];
 
   passthru.updateScript = nix-update-script { };
