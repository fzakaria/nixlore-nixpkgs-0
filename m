From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] mautrix-linkedin: 26.09 -> 26.11
Date: Sun, 25 Oct 2026 23:27:11 +0000
Message-ID: <579016.patch.9d98bf50dc7d@nixpkgs.nixlore.dev>
In-Reply-To: <579016@nixpkgs.nixlore.dev>
References: <579016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579016/commits/9d98bf50dc7dcd72f698899d410d0a0eadf2031c
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-linkedin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-linkedin/package.nix b/pkgs/by-name/ma/mautrix-linkedin/package.nix
index 6a4f663c9298..5bbc392b60ea 100644
--- a/pkgs/by-name/ma/mautrix-linkedin/package.nix
+++ b/pkgs/by-name/ma/mautrix-linkedin/package.nix
@@ -19,7 +19,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "mautrix-linkedin";
-  version = "26.09";
+  version = "26.11";
   tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
 
   __structuredAttrs = true;
@@ -28,10 +28,10 @@ buildGoModule (finalAttrs: {
     owner = "mautrix";
     repo = "linkedin";
     tag = finalAttrs.tag;
-    hash = "sha256-tGgxlcDq5BfGOmabukfDqZ88lcCLx4/WXHOYHuSxO04=";
+    hash = "sha256-If4IipwjrFEfAy84Ea2QWnynlbAHalX2vf3CszQaPYg=";
   };
 
-  vendorHash = "sha256-6WaikDU5tIMdZdBiAqMPOaiG+mmptTi7GFgPMxB/04E=";
+  vendorHash = "sha256-mjL+Dyq/f1A1nShVXo0TH5VxuVFNvsG45OnUSfpW6O0=";
 
   buildInputs = (lib.optional (!withGoolm) olm) ++ (lib.optional withGoolm stdenv.cc.cc.lib);
 
