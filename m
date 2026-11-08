From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.28.55 -> 1.29.7
Date: Sun, 08 Nov 2026 02:45:24 +0000
Message-ID: <584804.patch.755aae8b7665@nixpkgs.nixlore.dev>
In-Reply-To: <584804@nixpkgs.nixlore.dev>
References: <584804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584804/commits/755aae8b7665941a1e790a1771a0f9df7634fd49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 9c8fc8c2d503..2a9f5d1593a4 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "remnote";
-  version = "1.28.55";
+  version = "1.29.7";
 
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${finalAttrs.version}.AppImage";
-    hash = "sha256-JOYpDkroSIt5ixrqZiVEx8/F9Bf5MiZqGZekkQnooTU=";
+    hash = "sha256-ix98EzIq7GEz78FnC2e3uoJHuw3GtwvNhHeacfVtZKg=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
