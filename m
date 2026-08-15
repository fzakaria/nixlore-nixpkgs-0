From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bomly: 0.18.0 -> 0.23.0
Date: Sat, 15 Aug 2026 19:30:28 +0000
Message-ID: <553073.patch.24c9e5029529@nixpkgs.nixlore.dev>
In-Reply-To: <553073@nixpkgs.nixlore.dev>
References: <553073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553073/commits/24c9e502952989542c14af6c79956802ff587776
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bomly-dev/bomly-cli/compare/v0.18.0...v0.23.0

Changelog: https://github.com/bomly-dev/bomly-cli/releases/tag/v0.23.0
---
 pkgs/by-name/bo/bomly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bomly/package.nix b/pkgs/by-name/bo/bomly/package.nix
index 02667684cf59..3409b9b4b01f 100644
--- a/pkgs/by-name/bo/bomly/package.nix
+++ b/pkgs/by-name/bo/bomly/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "bomly";
-  version = "0.18.0";
+  version = "0.23.0";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "bomly-dev";
     repo = "bomly-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U7h9U4wiKohJQUauD8lmTScEWpT0kHZobJnJp8u0VbI=";
+    hash = "sha256-WA0RgFBKUMPcxcTQBJ6kXquCR8a2ltUTu+QS7Xeb5/E=";
   };
 
-  vendorHash = "sha256-rO1hymsyc6Ar7PtNLymP66tKK6X6mwVz4kQt4UzzwDI=";
+  vendorHash = "sha256-wXHeXqM0F6sZ9BFTZuvh0VsuA9aaqipCFdzfqSrHlqI=";
 
   # .gitattributes excludes all testdata from the GitHub tarball
   postPatch = ''
