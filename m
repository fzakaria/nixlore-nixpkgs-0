From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resolvematrix: 1.4.2 -> 1.5.0
Date: Wed, 18 Nov 2026 22:35:47 +0000
Message-ID: <590132.patch.2725c3700955@nixpkgs.nixlore.dev>
In-Reply-To: <590132@nixpkgs.nixlore.dev>
References: <590132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590132/commits/2725c3700955edd58634587e6ef455efa58872ec
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resolvematrix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/resolvematrix/package.nix b/pkgs/by-name/re/resolvematrix/package.nix
index ad597fed6181..d44c6692883a 100644
--- a/pkgs/by-name/re/resolvematrix/package.nix
+++ b/pkgs/by-name/re/resolvematrix/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "resolvematrix";
-  version = "1.4.2";
+  version = "1.5.0";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "continuwuation";
     repo = "resolvematrix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dySZE0P0IdAvCmVzh3H/LhfhCE8kNxeSRL5G1ydERqk=";
+    hash = "sha256-k5n7OQh+lQUMap9fvscpRxHLSQFzZ/7aRhqy7JSop7U=";
   };
 
   buildAndTestSubdir = "cli";
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-SewOK4bp58P4QW86ayF956nrfGVNJsz6DDQhXnoxVQw=";
+    hash = "sha256-H2IpJdYp/J/C9GmxPyPlijumjJ0qxONMwJUhKvszI6s=";
   };
 
   meta = {
