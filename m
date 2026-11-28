From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tether: 0.3.6 -> 0.3.7
Date: Sat, 28 Nov 2026 15:36:06 +0000
Message-ID: <594610.patch.98c9ceec23f0@nixpkgs.nixlore.dev>
In-Reply-To: <594610@nixpkgs.nixlore.dev>
References: <594610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594610/commits/98c9ceec23f0f612bb324361fde152d7ddd8bcac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tether/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tether/package.nix b/pkgs/by-name/te/tether/package.nix
index 3ed55ec00d39..b87a8d72cfb3 100644
--- a/pkgs/by-name/te/tether/package.nix
+++ b/pkgs/by-name/te/tether/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tether";
-  version = "0.3.6";
+  version = "0.3.7";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "zackb";
     repo = "tether";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vdAjOi9e4L7M5RfYDuyl5ipbiEK+NU0MR30khCOucLo=";
+    hash = "sha256-lZAjwQJj9uUFuo5hhd/AQqr561bQ90fJSYY1n+wbsNE=";
   };
 
   postPatch = ''
