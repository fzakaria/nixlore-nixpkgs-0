From: "control-o" <ctrl.o.ctrl.i@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-websocket: 0.2.1 -> 0.3.0 guile-hoot 0.8.0 build is partially broken and needs guile-websocket 0.3.0 to run hoot cli
Date: Tue, 17 Mar 2026 22:54:11 +0000
Message-ID: <500857.patch.e005bc00244f@nixpkgs.nixlore.dev>
In-Reply-To: <500857@nixpkgs.nixlore.dev>
References: <500857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500857/commits/e005bc00244fa23185ac3390d59ec732b0c018c2
X-GitHub-Login: control-o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-websocket/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-websocket/package.nix b/pkgs/by-name/gu/guile-websocket/package.nix
index 14a04a1845f6..b5a4c04aebf9 100644
--- a/pkgs/by-name/gu/guile-websocket/package.nix
+++ b/pkgs/by-name/gu/guile-websocket/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-websocket";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchurl {
     url = "https://files.dthompson.us/releases/guile-websocket/guile-websocket-${finalAttrs.version}.tar.gz";
-    hash = "sha256-MurFAPXYjp1oq9gNCIH2e8xLmVsMUH0OdCpTVxhffVU=";
+    hash = "sha256-G6bA0dF19KaLWM4AMldHfjkx/qDXBZOIGqcXfLmUg/w=";
   };
 
   strictDeps = true;
