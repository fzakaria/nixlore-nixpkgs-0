From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-talk-desktop: 2.2.4 -> 2.3.2
Date: Fri, 18 Sep 2026 12:40:04 +0000
Message-ID: <564578.patch.c5205c9295ec@nixpkgs.nixlore.dev>
In-Reply-To: <564578@nixpkgs.nixlore.dev>
References: <564578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564578/commits/c5205c9295ec8590f5d2d20434cc7fd31ee0eff3
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 2912d4f85ce4..cf9e5cbececd 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -33,11 +33,11 @@
 }:
 let
   pname = "nextcloud-talk-desktop";
-  version = "2.2.4"; # Ensure both hashes (Linux and Darwin) are updated!
+  version = "2.3.2"; # Ensure both hashes (Linux and Darwin) are updated!
 
   hashes = {
-    linux = "sha256-veIuQqxLxhvJuezJ1dL0+ranMrf9p3YEJ2hFhzuZj0I=";
-    darwin = "sha256-YLD4adfWlRRndQMjSXxERK1aCjLUVq0YoV9bJyu+0BA=";
+    linux = "sha256-F1PIsiMd+Ve9SX31PRB9D+cbsPZzJof6Yvq70CeqCm4=";
+    darwin = "sha256-0/Q6ybJFMxIguwppAwXVylyevdRqcK1xrI/dpwrFhmA=";
   };
 
   # Only x86_64-linux is supported with Darwin support being universal
