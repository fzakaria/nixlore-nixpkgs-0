From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mrboom: 0-unstable-2026-03-31 -> 0-unstable-2026-06-25
Date: Mon, 02 Nov 2026 18:23:24 +0000
Message-ID: <582344.patch.8132c322415f@nixpkgs.nixlore.dev>
In-Reply-To: <582344@nixpkgs.nixlore.dev>
References: <582344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582344/commits/8132c322415f184b89efb6dbe0886fb73edcdfa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mrboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mrboom.nix b/pkgs/by-name/li/libretroPackages/cores/mrboom.nix
index 852182f14ede..b9511a31b347 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mrboom.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mrboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "mrboom";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-06-25";
 
   src = fetchFromGitHub {
     owner = "Javanaise";
     repo = "mrboom-libretro";
-    rev = "96f89550a3518dffe2e7561c971119a39d90de97";
-    hash = "sha256-EcRXh39mldlI6fcrV1gaL/r1SGvrFe7jo35iQ47nTmo=";
+    rev = "40ac32020b540c4bb418c7d798a990932a65da04";
+    hash = "sha256-Iirhd/Z/7ouTejoG6K87iGIsfTgKbThWv2QjlItcf94=";
     fetchSubmodules = true;
   };
 
