From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare-signal: 0.22.2 -> 0.22.4
Date: Mon, 12 Oct 2026 21:48:24 +0000
Message-ID: <573397.patch.71a79ff18152@nixpkgs.nixlore.dev>
In-Reply-To: <573397@nixpkgs.nixlore.dev>
References: <573397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573397/commits/71a79ff18152e3f1b4cdf7fa6f0cf32b24e235af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/flare/-/compare/0.22.2...0.22.4

Changelog: https://gitlab.com/schmiddi-on-mobile/flare/-/blob/0.22.4/CHANGELOG.md
---
 pkgs/by-name/fl/flare-signal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index b9d4c3b23cfe..17e743c37d86 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -24,18 +24,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
-  version = "0.22.2";
+  version = "0.22.4";
 
   src = fetchFromGitLab {
     owner = "schmiddi-on-mobile";
     repo = "flare";
     tag = finalAttrs.version;
-    hash = "sha256-D6jhEfsLxQI2/pU6IPFtMmbCEPWASjbd1gVAX5G7Snk=";
+    hash = "sha256-2JNHuqxUkfNIg4NQhey+VvFJuslQZxtc79aXSw9TiyA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-NsBuEujUvrflgpx20tqJVluFVwXJgCYQCDlmNDtncjQ=";
+    hash = "sha256-j5kWGl7L6Q+GfHI+PDBi3muqo8mLAe1ACaU4ZiQMqTA=";
   };
 
   nativeBuildInputs = [
