From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordpass: 6.5.20 -> 7.6.18
Date: Sat, 02 May 2026 20:33:28 +0000
Message-ID: <515960.patch.515b5bb6ca97@nixpkgs.nixlore.dev>
In-Reply-To: <515960@nixpkgs.nixlore.dev>
References: <515960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515960/commits/515b5bb6ca9782aa0c57f6112a0800665f69ffc7
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nordpass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 86ae3ad11a0e..fdce9671f2b6 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -51,8 +51,8 @@
 let
   # determine these versions from
   # curl -H 'Snap-Device-Series: 16' http://api.snapcraft.io/v2/snaps/info/nordpass
-  version = "6.5.20";
-  snapVersion = "203";
+  version = "7.6.18";
+  snapVersion = "221";
   snapId = "00CQ2MvSr0Ex7zwdGhCYTa0ZLMw3H6hf";
   snapBaseUrl = "https://api.snapcraft.io/api/v1/snaps/download/";
 
@@ -109,7 +109,7 @@ let
 
     src = fetchurl {
       url = "${snapBaseUrl}${snapId}_${snapVersion}.snap";
-      hash = "sha256-t78kbKVI9WAhL1+1qZ4tJWXUoXhXUCuUYobbbm09peA=";
+      hash = "sha256-KIFdUwyojAYTAaBXyLAgsHxMIAfS2rK4b2xtuJjwH8A=";
     };
 
     nativeBuildInputs = [ squashfsTools ];
