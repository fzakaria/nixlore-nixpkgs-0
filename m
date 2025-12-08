From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] izrss: 0.2.0 -> 0.3.0
Date: Mon, 08 Dec 2025 19:41:27 +0000
Message-ID: <469075.patch.e6d4bd5bd228@nixpkgs.nixlore.dev>
In-Reply-To: <469075@nixpkgs.nixlore.dev>
References: <469075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469075/commits/e6d4bd5bd228c4037c58d2ca5e1c62f94b1361d3
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/isabelroses/izrss/compare/v0.2.0...v0.3.0

Changelog: https://github.com/isabelroses/izrss/releases/v0.3.0
---
 pkgs/by-name/iz/izrss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iz/izrss/package.nix b/pkgs/by-name/iz/izrss/package.nix
index 3c7a25c7850d..08e213adbc89 100644
--- a/pkgs/by-name/iz/izrss/package.nix
+++ b/pkgs/by-name/iz/izrss/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "izrss";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "isabelroses";
     repo = "izrss";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t+RtdKrYI0MNGSR1ABvClKv+hUJ4Tpg7yKS2qbm7BKc=";
+    hash = "sha256-cBkq+Xq6FxizftYZ1YelYdubWNakLbkhGE55hkOr4Qo=";
   };
 
   ldflags = [
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-2L/EUoPbz6AZqv84XPhiZhImOL4wyBOzx6Od4+nTJeY=";
+  vendorHash = "sha256-hiqheaGCtybrK5DZYz2GsYvTlUZDGu04wDjQqfE7O3k=";
 
   meta = {
     description = "RSS feed reader for the terminal written in Go";
