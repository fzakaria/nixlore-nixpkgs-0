From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dinish: 4.006 -> 4.007
Date: Mon, 03 Nov 2025 23:29:05 +0000
Message-ID: <458277.patch.a7296a340ba7@nixpkgs.nixlore.dev>
In-Reply-To: <458277@nixpkgs.nixlore.dev>
References: <458277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458277/commits/a7296a340ba76655e554e298388777398dc52748
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dinish/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dinish/package.nix b/pkgs/by-name/di/dinish/package.nix
index 93ecb7c364bc..15d04fb41e95 100644
--- a/pkgs/by-name/di/dinish/package.nix
+++ b/pkgs/by-name/di/dinish/package.nix
@@ -7,12 +7,12 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "dinish";
-  version = "4.006";
+  version = "4.007";
 
   src = fetchzip {
     url = "https://github.com/playbeing/dinish/releases/download/v${version}/dinish-ttf.zip";
     stripRoot = false;
-    hash = "sha256-IWguCiDSeQ+f/saNoyk2pUF/k0pEiFweXinoqOEVWEI=";
+    hash = "sha256-u/AYA9/8piZ6hz4XD3uSruOM0deeXQ5Gb0N/8rlDiP0=";
   };
 
   installPhase = ''
