From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gotenberg: 8.35.0 -> 8.36.0
Date: Fri, 13 Nov 2026 17:16:20 +0000
Message-ID: <587767.patch.b2bb15e4704d@nixpkgs.nixlore.dev>
In-Reply-To: <587767@nixpkgs.nixlore.dev>
References: <587767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587767/commits/b2bb15e4704dac1de68b450036b9e0c1540018f9
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gotenberg/gotenberg/compare/v8.35.0...v8.36.0

Changelog: https://github.com/gotenberg/gotenberg/releases/tag/v8.36.0
(cherry picked from commit 4aae1f63343e60dc5a44e52c0c702be69d846c16)
---
 pkgs/by-name/go/gotenberg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index 65a2e7db9fca..fac4e22a632a 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -24,7 +24,7 @@ let
 in
 buildGo126Module (finalAttrs: {
   pname = "gotenberg";
-  version = "8.35.0";
+  version = "8.36.0";
 
   outputs = [
     "out"
@@ -35,10 +35,10 @@ buildGo126Module (finalAttrs: {
     owner = "gotenberg";
     repo = "gotenberg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fdk+bweaaw60RSEwKNjEa73bgcwwUPj0WP8SS01WMaw=";
+    hash = "sha256-mIaTANaES3FilK5345FlaVBfwaPRmryV44AJkSgak4w=";
   };
 
-  vendorHash = "sha256-QkdwzKsmD8XkXgJvAA+H4L6QQSh9BatIgbk0loVsEGA=";
+  vendorHash = "sha256-sU1yquAP63+/q102b7PkBY5hr/xlCOjS/AYDF4lp8OY=";
 
   postPatch = ''
     find ./pkg -name '*_test.go' -exec sed -i -e 's#/tests#${finalAttrs.src}#g' {} \;
