From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dua: 2.46.0 -> 3.0.1
Date: Tue, 10 Nov 2026 09:32:17 +0000
Message-ID: <586016.patch.b055af07774e@nixpkgs.nixlore.dev>
In-Reply-To: <586016@nixpkgs.nixlore.dev>
References: <586016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586016/commits/b055af07774e63f144259cfa091ca80b7ac53199
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Byron/dua-cli/compare/v2.46.0...v3.0.1
Changelog: https://github.com/Byron/dua-cli/blob/v3.0.1/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/du/dua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index b776294a5017..77378e5e7f56 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dua";
-  version = "2.46.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "Byron";
     repo = "dua-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NBuMHQIlTCnYFmmPW8sHQp0WADriIL8q9t05R7OUgUY=";
+    hash = "sha256-oxpIvsegQHoJZBKQOPBiQsUfgWr5YwOndcj9NykcCmE=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-Hw5LxWoew2CMA/FV+et7YzMZEP+G6R8GOigNwlHVo7M=";
+  cargoHash = "sha256-QTuAypyhj5iISW114irap6ZSL4z/kAVbIyFhpWXkSLw=";
 
   checkFlags = [
     # Skip interactive tests
