From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bomly: 0.24.2 -> 0.30.1
Date: Sun, 15 Nov 2026 02:37:35 +0000
Message-ID: <588445.patch.5f92909814a0@nixpkgs.nixlore.dev>
In-Reply-To: <588445@nixpkgs.nixlore.dev>
References: <588445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588445/commits/5f92909814a02b3a61c31c02b3e10beaff35ea41
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bomly-dev/bomly-cli/compare/v0.24.2...v0.30.1

Changelog: https://github.com/bomly-dev/bomly-cli/releases/tag/v0.30.1
---
 pkgs/by-name/bo/bomly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bomly/package.nix b/pkgs/by-name/bo/bomly/package.nix
index a18799e78eb6..f4f4befd4bf5 100644
--- a/pkgs/by-name/bo/bomly/package.nix
+++ b/pkgs/by-name/bo/bomly/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "bomly";
-  version = "0.24.2";
+  version = "0.30.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "bomly-dev";
     repo = "bomly-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Io2bjFwKghi0Y9Zjq2W3q8pplh9LrKmDH0iK8y3igfM=";
+    hash = "sha256-iXL6LXUj9RGkmaPj9hzJjfqPF1ED6j84mTeuYY6uXuY=";
   };
 
-  vendorHash = "sha256-vCYu//mzWyc5DKwnPzDAd1QkwUU4JGFE6yxwCEFZjyo=";
+  vendorHash = "sha256-qhpTpuBRuxU+U+ZfBNnGPPazdDF6O9NcV2QoB2Atl+4=";
 
   # .gitattributes excludes all testdata from the GitHub tarball
   postPatch = ''
