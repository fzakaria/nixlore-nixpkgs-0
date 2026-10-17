From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare-signal: 0.22.4 -> 0.22.6
Date: Sat, 17 Oct 2026 23:15:04 +0000
Message-ID: <575431.patch.144cf4aefc2d@nixpkgs.nixlore.dev>
In-Reply-To: <575431@nixpkgs.nixlore.dev>
References: <575431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575431/commits/144cf4aefc2d5c6f4876bfb1bf719469775d9be0
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/flare/-/compare/0.22.4...0.22.6

Changelog: https://gitlab.com/schmiddi-on-mobile/flare/-/blob/0.22.6/CHANGELOG.md
---
 pkgs/by-name/fl/flare-signal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 17e743c37d86..27821b5c67dd 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -24,18 +24,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
-  version = "0.22.4";
+  version = "0.22.6";
 
   src = fetchFromGitLab {
     owner = "schmiddi-on-mobile";
     repo = "flare";
     tag = finalAttrs.version;
-    hash = "sha256-2JNHuqxUkfNIg4NQhey+VvFJuslQZxtc79aXSw9TiyA=";
+    hash = "sha256-sZX5r0uyMor1GLGnRbCD640Nwx8WtV6WPHiUps2V4YM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-j5kWGl7L6Q+GfHI+PDBi3muqo8mLAe1ACaU4ZiQMqTA=";
+    hash = "sha256-wV91QvIeMOVp/hXysYkL4llWOvwOI1sDrxUdNWnNwMk=";
   };
 
   nativeBuildInputs = [
