From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ladspaH: 1.15 -> 1.17
Date: Mon, 17 Nov 2025 23:47:18 +0000
Message-ID: <462732.patch.8b1d51d891cd@nixpkgs.nixlore.dev>
In-Reply-To: <462732@nixpkgs.nixlore.dev>
References: <462732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462732/commits/8b1d51d891cda17113bf78e37062a8e57bfe999b
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladspaH/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/ladspaH/package.nix b/pkgs/by-name/la/ladspaH/package.nix
index 7c2515002b1c..fbd90eb81df7 100644
--- a/pkgs/by-name/la/ladspaH/package.nix
+++ b/pkgs/by-name/la/ladspaH/package.nix
@@ -5,10 +5,10 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladspa.h";
-  version = "1.15";
+  version = "1.17";
   src = fetchurl {
     url = "https://www.ladspa.org/download/ladspa_sdk_${finalAttrs.version}.tgz";
-    sha256 = "1vgx54cgsnc3ncl9qbgjbmq12c444xjafjkgr348h36j16draaa2";
+    hash = "sha256-J9JPJ55Lgb0X7L3MOOTEKZG7OIgmwLIABnzg61nT2ls=";
   };
 
   installPhase = ''
