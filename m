From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordpass: 7.6.18 -> 7.10.9
Date: Sat, 19 Sep 2026 23:28:00 +0000
Message-ID: <565071.patch.4fbee5fae7e1@nixpkgs.nixlore.dev>
In-Reply-To: <565071@nixpkgs.nixlore.dev>
References: <565071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565071/commits/4fbee5fae7e1104ab0593e3b2694579a54539f89
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nordpass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 27bc82024cae..9043c20d15d2 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -51,8 +51,8 @@
 let
   # determine these versions from
   # curl -H 'Snap-Device-Series: 16' http://api.snapcraft.io/v2/snaps/info/nordpass
-  version = "7.6.18";
-  snapVersion = "221";
+  version = "7.10.9";
+  snapVersion = "229";
   snapId = "00CQ2MvSr0Ex7zwdGhCYTa0ZLMw3H6hf";
   snapBaseUrl = "https://api.snapcraft.io/api/v1/snaps/download/";
 
@@ -109,7 +109,7 @@ let
 
     src = fetchurl {
       url = "${snapBaseUrl}${snapId}_${snapVersion}.snap";
-      hash = "sha256-KIFdUwyojAYTAaBXyLAgsHxMIAfS2rK4b2xtuJjwH8A=";
+      hash = "sha256-moxML5rzzAZ+Smbxt5vvC8KFpBc43JL1D4biVCCim58=";
     };
 
     nativeBuildInputs = [ squashfs-tools ];
