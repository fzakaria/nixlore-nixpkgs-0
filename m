From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfrida-core: 17.26.2 -> 17.30.0
Date: Fri, 20 Nov 2026 04:29:37 +0000
Message-ID: <590734.patch.d82f0b4a8efe@nixpkgs.nixlore.dev>
In-Reply-To: <590734@nixpkgs.nixlore.dev>
References: <590734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590734/commits/d82f0b4a8efefe660220bea379f10e7c56f03880
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfrida-core/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libfrida-core/package.nix b/pkgs/by-name/li/libfrida-core/package.nix
index ec44d6bac209..55ddfa46e9c2 100644
--- a/pkgs/by-name/li/libfrida-core/package.nix
+++ b/pkgs/by-name/li/libfrida-core/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "libfrida-core";
-  version = "17.26.2";
+  version = "17.30.0";
 
   src =
     finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
@@ -29,15 +29,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sources = {
       x86_64-linux = fetchurl {
         url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-linux-x86_64.tar.xz";
-        hash = "sha256-bhdRm3Avgv+Lf7CNRLI5Mo3kyhpOY1Ky3dfS42fyPOw=";
+        hash = "sha256-H7eUPZIwWCgTvWpdfhOdLBm/wPc84+MdGjwBYaCvRt4=";
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-linux-arm64.tar.xz";
-        hash = "sha256-07lF3f0qwPn1fFSNlTk3XgDOSv/s/IJ3CwzTdpDbuS0=";
+        hash = "sha256-EL9XqsI4Wjmfj0NmEQgylWbXwXOSe8X/oknMK9Z9QWs=";
       };
       aarch64-darwin = fetchurl {
         url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-macos-arm64.tar.xz";
-        hash = "sha256-om+G9Pqxud5rSBk3YZfzSQBolKz6gT0ZjJ9p40B6crQ=";
+        hash = "sha256-/spx6I6K3HgrPxC1dAtkRXtUzZ3QcO52TTABFZr3cqI=";
       };
     };
     updateScript = writeShellScript "update-libfrida-core" ''
