From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dolphin: 0-unstable-2026-11-25 -> 0-unstable-2026-12-03
Date: Mon, 07 Dec 2026 21:46:02 +0000
Message-ID: <598944.patch.c844ae0ad6e8@nixpkgs.nixlore.dev>
In-Reply-To: <598944@nixpkgs.nixlore.dev>
References: <598944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598944/commits/c844ae0ad6e866293ace164efb7ecda61e612604
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dolphin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
index bc8f0b7f8ace..181cbce0c973 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
@@ -20,13 +20,13 @@
 }:
 mkLibretroCore {
   core = "dolphin";
-  version = "0-unstable-2026-11-25";
+  version = "0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dolphin";
-    rev = "a91b1d311d4d57757282e0644a63bfd100d8d232";
-    hash = "sha256-Y18IQFx8eh1PoFznbHbO7qVnMKIMsRMqBAAh9CObMp0=";
+    rev = "ef51acdf9160f57da0222c2f9a705b685b5690a5";
+    hash = "sha256-GbiLsy574lEZwmcWCbczSReEmZMKiVFlDIp5gk5Lze0=";
     fetchSubmodules = true;
   };
 
