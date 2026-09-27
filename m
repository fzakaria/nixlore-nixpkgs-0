From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.swanstation: 0-unstable-2026-08-11 -> 0-unstable-2026-09-17
Date: Sun, 27 Sep 2026 22:07:24 +0000
Message-ID: <567670.patch.68ca96ea3f9e@nixpkgs.nixlore.dev>
In-Reply-To: <567670@nixpkgs.nixlore.dev>
References: <567670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567670/commits/68ca96ea3f9ebf8154e890184220bf6744da8c5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/swanstation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
index 59717cdbd121..cca79bc51c2d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "swanstation";
-  version = "0-unstable-2026-08-11";
+  version = "0-unstable-2026-09-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "swanstation";
-    rev = "7f69c199ed88d5723f71dd3a6e9c1b7a45b535a6";
-    hash = "sha256-16ZdvG/N31vCC/kI8INH1PkmdfzHhQ2pnrUrzblCayg=";
+    rev = "b6c30a7b270a3f68ac41f268eafdfa678d17dea2";
+    hash = "sha256-b/vrvb23QOkZJb6GIpNxwYu5SpJ0s1NjdSAFJlcQMk0=";
   };
 
   extraNativeBuildInputs = [ cmake ];
