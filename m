From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbthrift: 2026.07.27.00 -> 2026.08.03.00
Date: Sun, 16 Aug 2026 23:05:04 +0000
Message-ID: <553466.patch.ff6394382640@nixpkgs.nixlore.dev>
In-Reply-To: <553466@nixpkgs.nixlore.dev>
References: <553466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553466/commits/ff639438264076a678c2cb94a4b2fcd643aa2567
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbthrift/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index 141c170c5ef2..63ecdc8100d5 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fbthrift";
-  version = "2026.07.27.00";
+  version = "2026.08.03.00";
 
   outputs = [
     # Trying to split this up further into `bin`, `out`, and `dev`
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "fbthrift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bzi4DRGOQy8HXLQa6roMY3CRqteoJxz2Xo6SsLfOdhY=";
+    hash = "sha256-LsGW2M9N/X50Ow0qUGJ7NurrrgmT11SHuhgM21r/2lc=";
   };
 
   patches = [
