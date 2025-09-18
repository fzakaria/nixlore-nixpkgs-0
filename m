From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] joplin-desktop: use electron_36
Date: Thu, 18 Sep 2025 22:42:30 +0000
Message-ID: <444152.patch.9a4677d3d879@nixpkgs.nixlore.dev>
In-Reply-To: <444152@nixpkgs.nixlore.dev>
References: <444152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444152/commits/9a4677d3d879aa2bb2ce0cdb4798fe66d340621c
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f619c0c3ccbc17946cc117599d26c2e1b829588)
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index dd1fd8913c25..37ce778a7803 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -13,7 +13,7 @@
   cairo,
   pixman,
   libsecret,
-  electron,
+  electron_36,
   xcbuild,
   buildPackages,
   callPackage,
@@ -23,6 +23,7 @@
 }:
 
 let
+  electron = electron_36;
   yarn-berry = yarn-berry_3;
 
   releaseData = lib.importJSON ./release-data.json;
