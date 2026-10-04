From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] grsync: remove rsync from buildInputs
Date: Sun, 04 Oct 2026 14:58:18 +0000
Message-ID: <570175.patch.3a1195114912@nixpkgs.nixlore.dev>
In-Reply-To: <570175@nixpkgs.nixlore.dev>
References: <570175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570175/commits/3a11951149125984656e0fab1b2e83aa28f2644b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rsync is not used by grsync at build time.
---
 pkgs/by-name/gr/grsync/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gr/grsync/package.nix b/pkgs/by-name/gr/grsync/package.nix
index 20915e37a877..0435423cafe7 100644
--- a/pkgs/by-name/gr/grsync/package.nix
+++ b/pkgs/by-name/gr/grsync/package.nix
@@ -5,7 +5,6 @@
   gtk3,
   intltool,
   pkg-config,
-  rsync,
   wrapGAppsHook3,
 }:
 
@@ -26,7 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gtk3
-    rsync
   ];
 
   meta = {
