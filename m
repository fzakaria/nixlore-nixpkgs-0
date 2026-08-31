From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bomly: 0.23.0 -> 0.24.2
Date: Mon, 31 Aug 2026 15:36:18 +0000
Message-ID: <558449.patch.0f2343a9a1a8@nixpkgs.nixlore.dev>
In-Reply-To: <558449@nixpkgs.nixlore.dev>
References: <558449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558449/commits/0f2343a9a1a8713c93ea8f16682bbff186bfc035
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bomly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bomly/package.nix b/pkgs/by-name/bo/bomly/package.nix
index 3409b9b4b01f..a18799e78eb6 100644
--- a/pkgs/by-name/bo/bomly/package.nix
+++ b/pkgs/by-name/bo/bomly/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "bomly";
-  version = "0.23.0";
+  version = "0.24.2";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "bomly-dev";
     repo = "bomly-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WA0RgFBKUMPcxcTQBJ6kXquCR8a2ltUTu+QS7Xeb5/E=";
+    hash = "sha256-Io2bjFwKghi0Y9Zjq2W3q8pplh9LrKmDH0iK8y3igfM=";
   };
 
-  vendorHash = "sha256-wXHeXqM0F6sZ9BFTZuvh0VsuA9aaqipCFdzfqSrHlqI=";
+  vendorHash = "sha256-vCYu//mzWyc5DKwnPzDAd1QkwUU4JGFE6yxwCEFZjyo=";
 
   # .gitattributes excludes all testdata from the GitHub tarball
   postPatch = ''
