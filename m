From: "Marko Muller" <mx2uller@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sview: 26.07 -> 26.09
Date: Sun, 13 Sep 2026 17:25:54 +0000
Message-ID: <562958.patch.a00f8f41d8b4@nixpkgs.nixlore.dev>
In-Reply-To: <562958@nixpkgs.nixlore.dev>
References: <562958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562958/commits/a00f8f41d8b4345440a0dc02ed7e96301153ccb1
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
index e2a83a4014ca..40db919232f5 100644
--- a/pkgs/by-name/sv/sview/package.nix
+++ b/pkgs/by-name/sv/sview/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sview";
-  version = "26.07";
+  version = "26.09";
 
   src = fetchFromGitHub {
     owner = "gkv311";
     repo = "sview";
     tag = lib.replaceString "." "_" version;
-    hash = "sha256-Kyz+FHYpBKKAyHMEM0DTKNNIAw4/tORxeCOFOLySspY=";
+    hash = "sha256-q254Yw7uipeYHwaTYoHlK3hBveWbhtn5zguwCgqEjYE=";
   };
 
   droidSansFallback = fetchurl {
