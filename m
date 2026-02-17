From: "jthulhu" <jthulhu@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean4: 4.27 -> 4.28
Date: Tue, 17 Feb 2026 11:18:45 +0000
Message-ID: <491355.patch.065d62e3220f@nixpkgs.nixlore.dev>
In-Reply-To: <491355@nixpkgs.nixlore.dev>
References: <491355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491355/commits/065d62e3220f0d25003a495fbfab5d0914726ece
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/leanprover/lean4/releases/tag/v4.28.0-rc1
- https://github.com/leanprover/lean4/releases/tag/v4.28.0
---
 pkgs/by-name/le/lean4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 9071d99bfa8e..fbe9891ea4ed 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.27.0";
+  version = "4.28.0";
 
   # Using a vendored version rather than nixpkgs' version to match the exact version required by
   # Lean.  Apparently, even a slight version change can impact greatly the final performance.
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "leanprover";
     repo = "lean4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nxAznaWQEilzn93SZTKLKL7TZEPD5LRcJLFmgoCWsXA=";
+    hash = "sha256-K6lWXZ8XVEv91skjCal+hML2Tzr9G804j9Roq+4HXQQ=";
   };
 
   postPatch =
