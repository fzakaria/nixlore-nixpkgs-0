From: "moni-dz" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glaze: 7.0.0 -> 7.0.1
Date: Sat, 17 Jan 2026 01:27:14 +0000
Message-ID: <480874.patch.cde23ba0b66e@nixpkgs.nixlore.dev>
In-Reply-To: <480874@nixpkgs.nixlore.dev>
References: <480874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480874/commits/cde23ba0b66ede036c5a744c242a93d1f8d70301
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/stephenberry/glaze/releases/tag/v7.0.1
---
 pkgs/by-name/gl/glaze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
index f2e519bf5364..747f13c499b4 100644
--- a/pkgs/by-name/gl/glaze/package.nix
+++ b/pkgs/by-name/gl/glaze/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (final: {
   pname = "glaze";
-  version = "7.0.0";
+  version = "7.0.1";
 
   src = fetchFromGitHub {
     owner = "stephenberry";
     repo = "glaze";
     tag = "v${final.version}";
-    hash = "sha256-bYXXQmrVnrBTW/r+fgRBPYfKGPtHvEDw0Sk6BYTMm/4=";
+    hash = "sha256-Gjq+uUD5+PvIhCDJLqxTbMs0GHyFt39BxR4cMm/un94=";
   };
 
   nativeBuildInputs = [ cmake ];
