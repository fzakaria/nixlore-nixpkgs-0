From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyrun: use aws-lc from system instead of cargo
Date: Sun, 08 Nov 2026 20:23:47 +0000
Message-ID: <585086.patch.b680fbe4c5c7@nixpkgs.nixlore.dev>
In-Reply-To: <585086@nixpkgs.nixlore.dev>
References: <585086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585086/commits/b680fbe4c5c7c073d558d560832d5476165c99e9
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for compilation after #537108
---
 pkgs/by-name/an/anyrun/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index ee796cb4c86d..e26db42c62d1 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   wrapGAppsHook4,
   anyrun-provider,
+  aws-lc,
   cairo,
   gdk-pixbuf,
   glib,
@@ -37,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     cairo
     gdk-pixbuf
     glib
