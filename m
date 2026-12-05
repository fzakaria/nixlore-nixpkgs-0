From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: 0.65.0 -> 0.66.1
Date: Sat, 05 Dec 2026 15:30:25 +0000
Message-ID: <597971.patch.24fed4de1593@nixpkgs.nixlore.dev>
In-Reply-To: <597971@nixpkgs.nixlore.dev>
References: <597971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597971/commits/24fed4de1593babc01e79763ecdd69bacab42ffe
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dprint/dprint/compare/0.65.0...0.66.1

Changelog: https://github.com/dprint/dprint/releases/tag/0.66.1
---
 pkgs/by-name/dp/dprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index db30041d73d6..97c1364571cb 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.65.0";
+  version = "0.66.1";
   __structuredAttrs = true;
 
   # Prefer repository rather than crate here
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-TA2Nw7eXdQQLI7WhIPZ5vxN5n4zuZhVLrEczIzo2uPs=";
+    hash = "sha256-JDXDweJzyXPWYPN/WIvimceBG9iRr2SuJBRKHk4r7B4=";
   };
 
-  cargoHash = "sha256-SbBRlOlmy641YK4YN13+XtPpjYlTysVBGphoPJv2Tzk=";
+  cargoHash = "sha256-JoI+oovf8k9DvGxIEW6C3NX21l7CboFSeTomGR7fBPc=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
