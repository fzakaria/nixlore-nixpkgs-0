From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _2ship2harkinian: add maintainer
Date: Wed, 15 Apr 2026 07:05:39 +0000
Message-ID: <510205.patch.4f97062bd36a@nixpkgs.nixlore.dev>
In-Reply-To: <510205@nixpkgs.nixlore.dev>
References: <510205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510205/commits/4f97062bd36a06a5c251c45ebda96c38abdd7248
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_2/_2ship2harkinian/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index 159a645cadae..ed77e1b5e6ab 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -300,7 +300,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PC port of Majora's Mask with modern controls, widescreen, high-resolution, and more";
     mainProgram = "2s2h";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ qubitnano ];
+    maintainers = with lib.maintainers; [
+      qubitnano
+      matteopacini
+    ];
     license = with lib.licenses; [
       # OTRExporter, ZAPDTR, libultraship, libgfxd, thread_pool
       mit
