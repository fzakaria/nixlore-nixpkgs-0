From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfce4-panel: 4.20.4 -> 4.20.5
Date: Thu, 14 Aug 2025 16:30:15 +0000
Message-ID: <433731.patch.b502d5e6ecb2@nixpkgs.nixlore.dev>
In-Reply-To: <433731@nixpkgs.nixlore.dev>
References: <433731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433731/commits/b502d5e6ecb272784f42a1fab14b31b04430e260
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfce4-panel/-/compare/xfce4-panel-4.20.4...xfce4-panel-4.20.5
---
 pkgs/desktops/xfce/core/xfce4-panel/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-panel/default.nix b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
index 4bbd3cde2dfe..03bf0bac5d42 100644
--- a/pkgs/desktops/xfce/core/xfce4-panel/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   mkXfceDerivation,
-  fetchpatch,
   python3,
   cairo,
   exo,
@@ -28,18 +27,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "xfce4-panel";
-  version = "4.20.4";
+  version = "4.20.5";
 
-  sha256 = "sha256-P1EZefpGRZ0DQ5S4Okw9pyly23d+UdPp5xMj1wJc44c=";
-
-  patches = [
-    # Fixes panel not shown on external display after reconnecting
-    # https://gitlab.xfce.org/xfce/xfce4-panel/-/issues/925
-    (fetchpatch {
-      url = "https://gitlab.xfce.org/xfce/xfce4-panel/-/commit/e2451cacd950f4b7539efd1e5e36b067515dba9b.patch";
-      hash = "sha256-h2iPlghHJeHD9PJp6RJrRx4MBsaqXuNclAJW6CKHE4A=";
-    })
-  ];
+  sha256 = "sha256-Jftj+EmmsKfK9jk8rj5uMjpteFUHFgOpoEol8JReDNI=";
 
   nativeBuildInputs = [
     python3
