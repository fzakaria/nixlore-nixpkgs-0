From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dua: 2.46.0 -> 3.0.3
Date: Mon, 16 Nov 2026 00:03:11 +0000
Message-ID: <588810.patch.6533d176cca0@nixpkgs.nixlore.dev>
In-Reply-To: <588810@nixpkgs.nixlore.dev>
References: <588810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588810/commits/6533d176cca0c451c592d362cdf31959e45b773c
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Byron/dua-cli/compare/v2.46.0...v3.0.3
Changelog: https://github.com/Byron/dua-cli/blob/v3.0.3/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/du/dua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index b776294a5017..4974f37fc0bb 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dua";
-  version = "2.46.0";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "Byron";
     repo = "dua-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NBuMHQIlTCnYFmmPW8sHQp0WADriIL8q9t05R7OUgUY=";
+    hash = "sha256-4bGyLKD18LOfnOwIIVorvZcnxWWvsj4YJ/dvRp/CX2U=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-Hw5LxWoew2CMA/FV+et7YzMZEP+G6R8GOigNwlHVo7M=";
+  cargoHash = "sha256-988dLATivNT7mah0Mzgfgz59RIzSgb0L9Esurw7QGfo=";
 
   checkFlags = [
     # Skip interactive tests
