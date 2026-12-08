From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-continuwuity_latest: 26.11.0 -> 26.11.1
Date: Tue, 08 Dec 2026 00:56:15 +0000
Message-ID: <599038.patch.6671d07a6fd6@nixpkgs.nixlore.dev>
In-Reply-To: <599038@nixpkgs.nixlore.dev>
References: <599038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599038/commits/6671d07a6fd661750fddf79dc44e3e97a37aeb33
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: not in unstable
---
 pkgs/by-name/ma/matrix-continuwuity_latest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
index 5b06737971ba..2d32445a268c 100644
--- a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
-  version = "26.11.0";
+  version = "26.11.1";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "continuwuation";
     repo = "continuwuity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MAPbQ+SKOIgDT7RQAVlhXSxX8/RhoZVs/CIpB9JdbKU=";
+    hash = "sha256-PLWzKJOYW1p9UcGWM8sxf2F7H7TIsIbz8ZKmB2f7yV8=";
   };
 
-  cargoHash = "sha256-PBgDIyDM4kYk/Ni0yoXfN6rxHCBWbRYU+7VyXnmFKhE=";
+  cargoHash = "sha256-QWzK8vHioKoDGaaKpbiyzZHAp30aXZXIRYJw/or72+U=";
 
   patches = [
     # continuwuity 26.11 relies on unstable features not in nixpkgs 26.05's rustc, so we patch
