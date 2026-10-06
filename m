From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] devilspie2: use lua5_5
Date: Tue, 06 Oct 2026 00:29:59 +0000
Message-ID: <570680.patch.664e69d0cd5c@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/664e69d0cd5c3f559fbb7c983d24a9e629b9969c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/de/devilspie2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devilspie2/package.nix b/pkgs/by-name/de/devilspie2/package.nix
index 157a4d532a82..6559a518bdc9 100644
--- a/pkgs/by-name/de/devilspie2/package.nix
+++ b/pkgs/by-name/de/devilspie2/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   glib,
   gtk3,
-  lua,
+  lua5_5,
   libwnck,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     gtk3
-    lua
+    lua5_5
     libwnck
   ];
 
