From: "Artemis" <artemis1855@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: 0.19.2 -> 0.19.3
Date: Mon, 02 Nov 2026 11:51:26 +0000
Message-ID: <582200.patch.9ea4515fa87d@nixpkgs.nixlore.dev>
In-Reply-To: <582200@nixpkgs.nixlore.dev>
References: <582200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582200/commits/9ea4515fa87d44b0a6ad63916b079cf4196e1e54
X-GitHub-Login: Artemis1855
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/patchelf/blob/0.19.3/ChangeLog.md
---
 pkgs/development/tools/misc/patchelf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 260271e221ff..783c72f97050 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "patchelf";
-  version = "0.19.2";
+  version = "0.19.3";
 
   src = fetchurl {
     url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-1K2aTlxongkRnOLzCpSw6LT5jHhZASPqIWZeNMaSiAE=";
+    hash = "sha256-INviPp28StdpB4qGetACwEKXoGn/k8lftyJC3VXU3W8=";
   };
 
   strictDeps = true;
