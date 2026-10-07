From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devilspie2: use lua5_5
Date: Wed, 07 Oct 2026 17:19:44 +0000
Message-ID: <571430.patch.9fc7ab53b19a@nixpkgs.nixlore.dev>
In-Reply-To: <571430@nixpkgs.nixlore.dev>
References: <571430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571430/commits/9fc7ab53b19a8f7ec5a637701e768a737b1be926
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
