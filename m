From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: 0.64.3 -> 0.65.0
Date: Thu, 26 Nov 2026 21:09:57 +0000
Message-ID: <593848.patch.c5f0fa6002e4@nixpkgs.nixlore.dev>
In-Reply-To: <593848@nixpkgs.nixlore.dev>
References: <593848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593848/commits/c5f0fa6002e439b190b35cd08161625b1ff9d856
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 302addb55b17..35be691ebd3b 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.64.3";
+  version = "0.65.0";
   __structuredAttrs = true;
 
   # Prefer repository rather than crate here
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-F5hsWyApk/a3rTHZqUF8gGxOsu8b1pJKiUwfdC6uG9w=";
+    hash = "sha256-TA2Nw7eXdQQLI7WhIPZ5vxN5n4zuZhVLrEczIzo2uPs=";
   };
 
-  cargoHash = "sha256-Q9U6HrRd/uv7VipV7hZkKHBt0ERDBpqMj7IW9nIMP4g=";
+  cargoHash = "sha256-SbBRlOlmy641YK4YN13+XtPpjYlTysVBGphoPJv2Tzk=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
