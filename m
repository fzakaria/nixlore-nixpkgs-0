From: "Fred Clausen" <43556888+fredclausen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23
Date: Mon, 06 Jul 2026 16:15:57 +0000
Message-ID: <539002.patch.13d743fbbbde@nixpkgs.nixlore.dev>
In-Reply-To: <539002@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002/commits/13d743fbbbde678d84c578440b6e2873a8def4e5
X-GitHub-Login: fredclausen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (Claude Opus 4.8)
---
 pkgs/by-name/sk/skia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
index 69b04fc63b7c..a38903af0c18 100644
--- a/pkgs/by-name/sk/skia/package.nix
+++ b/pkgs/by-name/sk/skia/package.nix
@@ -30,13 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
   # Version from https://skia.googlesource.com/skia/+/refs/heads/main/RELEASE_NOTES.md
   # or https://chromiumdash.appspot.com/releases
   # plus date of the tip of the corresponding chrome/m$version branch
-  version = "144-unstable-2025-12-02";
+  version = "148-unstable-2026-06-23";
 
   src = fetchgit {
     url = "https://skia.googlesource.com/skia.git";
     # Tip of the chrome/m$version branch
-    rev = "ee20d565acb08dece4a32e3f209cdd41119015ca";
-    hash = "sha256-0LiFK/8873gei70iVhNGRlcFeGIp7tjDEfxTBz1LYv8=";
+    rev = "46f2e16555cac1211f4087cf24728fd741ac6495";
+    hash = "sha256-vpd/W0C8zT+wzShdJYdd18GmNp/TklqF7bGZxfIaDDM=";
   };
 
   postPatch = ''
