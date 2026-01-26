From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] joplin-desktop: unpin electron
Date: Mon, 26 Jan 2026 16:26:35 +0000
Message-ID: <484066.patch.9a9c73bf0ebc@nixpkgs.nixlore.dev>
In-Reply-To: <484066@nixpkgs.nixlore.dev>
References: <484066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484066/commits/9a9c73bf0ebcfab7e6051d423241107b574b41dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 42ed8edc8fb5ef29000b4c0a6a6d8b61e09678d1)
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 70f8ce1df535..314017aa7c0a 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -13,7 +13,7 @@
   cairo,
   pixman,
   libsecret,
-  electron_37,
+  electron,
   xcbuild,
   buildPackages,
   callPackage,
@@ -23,7 +23,6 @@
 }:
 
 let
-  electron = electron_37;
   yarn-berry = yarn-berry_4;
 
   releaseData = lib.importJSON ./release-data.json;
