From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.30.4 -> 1.30.9
Date: Tue, 01 Dec 2026 00:06:00 +0000
Message-ID: <595871.patch.de752374718b@nixpkgs.nixlore.dev>
In-Reply-To: <595871@nixpkgs.nixlore.dev>
References: <595871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595871/commits/de752374718bffb5f63b8485f1f28de78ac6237e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 278920573557..0716a073b287 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "remnote";
-  version = "1.30.4";
+  version = "1.30.9";
 
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${finalAttrs.version}.AppImage";
-    hash = "sha256-yJ/awldEV1asz2Xr0BVrSwqiVRoi5dvWmC4R+uIFJ0o=";
+    hash = "sha256-a3M2V9PZUEJcc5lmjeb1omtOHUb0fnD8l39rfQbXxE4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
