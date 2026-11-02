From: "Alejandro Pinar Ruiz" <alejandropinarruiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: 0.15.2 -> 0.19.3
Date: Mon, 02 Nov 2026 07:17:31 +0000
Message-ID: <582116.patch.8002c190b50d@nixpkgs.nixlore.dev>
In-Reply-To: <582116@nixpkgs.nixlore.dev>
References: <582116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582116/commits/8002c190b50d37e404f33dbca004b1b24ff3a52e
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patchelf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 5cf6d8bc502f..783c72f97050 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "patchelf";
-  version = "0.15.2";
+  version = "0.19.3";
 
   src = fetchurl {
     url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+    hash = "sha256-INviPp28StdpB4qGetACwEKXoGn/k8lftyJC3VXU3W8=";
   };
 
   strictDeps = true;
