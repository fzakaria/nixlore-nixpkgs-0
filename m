From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkill: 1.0.6 -> 1.0.7
Date: Mon, 26 Jan 2026 13:58:22 +0000
Message-ID: <484026.patch.c6cf147bce04@nixpkgs.nixlore.dev>
In-Reply-To: <484026@nixpkgs.nixlore.dev>
References: <484026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484026/commits/c6cf147bce04bae4950cafd10bcd0ab190fb710b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkill/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xk/xkill/package.nix b/pkgs/by-name/xk/xkill/package.nix
index 9577eb13c53b..ed7cca269274 100644
--- a/pkgs/by-name/xk/xkill/package.nix
+++ b/pkgs/by-name/xk/xkill/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xkill";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xkill-${finalAttrs.version}.tar.xz";
-    hash = "sha256-5aiqeMR1Z3sRUEZG2o2T2swwdEJYB2ospBiiRDiuuQc=";
+    hash = "sha256-X/JkvE7rwEWSVakgNtyNyEttSMrvhQn4ing76q3qdQs=";
   };
 
   strictDeps = true;
