From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lethe: 0.8.2 -> 1.0.1
Date: Wed, 11 Nov 2026 01:31:56 +0000
Message-ID: <586513.patch.4b87be63dd8d@nixpkgs.nixlore.dev>
In-Reply-To: <586513@nixpkgs.nixlore.dev>
References: <586513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586513/commits/4b87be63dd8d59e0a9b777f5b854622630c4d739
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lethe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lethe/package.nix b/pkgs/by-name/le/lethe/package.nix
index 73e11acde134..c19f9fa72a42 100644
--- a/pkgs/by-name/le/lethe/package.nix
+++ b/pkgs/by-name/le/lethe/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lethe";
-  version = "0.8.2";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "kostassoid";
     repo = "lethe";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-y2D/80pnpYpTl+q9COTQkvtj9lzBlOWuMcnn5WFnX8E=";
+    sha256 = "sha256-YDPD+7ZWNWL+/3o6BfIxAkzuXFlqjur6cNJlMgKKERA=";
   };
 
-  cargoHash = "sha256-Ky39RpLoYks4xDiheSsrUj3l/ZrGcY+y5IuDZ28pH/c=";
+  cargoHash = "sha256-7YQ+fBdz10HT5/AlxWSC7uMMlV4hCiY29bKgjUSgc44=";
 
   meta = {
     description = "Tool to wipe drives in a secure way";
