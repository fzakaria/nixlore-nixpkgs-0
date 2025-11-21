From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cup-docker-noserver: 3.4.3 -> 3.5.0
Date: Fri, 21 Nov 2025 01:19:51 +0000
Message-ID: <463600.patch.60004222418f@nixpkgs.nixlore.dev>
In-Reply-To: <463600@nixpkgs.nixlore.dev>
References: <463600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463600/commits/60004222418fbfef33d6a1036437a44c65dc6bbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cup-docker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
index 02645e5b6bd2..7438efa3ec85 100644
--- a/pkgs/by-name/cu/cup-docker/package.nix
+++ b/pkgs/by-name/cu/cup-docker/package.nix
@@ -10,12 +10,12 @@
 }:
 let
   pname = "cup-docker";
-  version = "3.4.3";
+  version = "3.5.0";
   src = fetchFromGitHub {
     owner = "sergi0g";
     repo = "cup";
     tag = "v${version}";
-    hash = "sha256-RRhUSL9TR7qr93F5+fyhGW7j6VTs+yVvpni/JHmC5os=";
+    hash = "sha256-dYWk2GMqSJiEHjEBEeMQCmCiVSwcsJwkAHYH0vYpxYA=";
   };
   web = stdenvNoCC.mkDerivation (finalAttrs: {
     pname = "${pname}-web";
