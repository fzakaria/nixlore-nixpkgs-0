From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: 2.105.0 -> 2.106.0
Date: Thu, 26 Nov 2026 03:51:27 +0000
Message-ID: <593424.patch.de59f753e08f@nixpkgs.nixlore.dev>
In-Reply-To: <593424@nixpkgs.nixlore.dev>
References: <593424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593424/commits/de59f753e08fe84abe50ab7edc988c04c3e345a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cli/cli/compare/v2.105.0...v2.106.0

Changelog: https://github.com/cli/cli/releases/tag/v2.106.0
(cherry picked from commit 7475619c23ef67c469c0422dead765d9c5156196)
---
 pkgs/by-name/gh/gh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index e2cc48705c72..524cf7d62e55 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.105.0";
+  version = "2.106.0";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,14 +23,14 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jg6Vo2KjHus46atQPcAKqUzah+HQOpzIgq6Q8uRvfps=";
+    hash = "sha256-TFOPR2dz0rpDWStrnq7GZZC0QoVeMHmVsqkonwi3934=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
     '';
   };
 
-  vendorHash = "sha256-uCWXmiLubzBmBmhU1m8/t5kJbKHpseTNlPq7JE6HUvU=";
+  vendorHash = "sha256-n2SJaKih74D/hos0aHrNokWopuF04uoGYlHCxQ/2IGw=";
 
   nativeBuildInputs = [
     installShellFiles
