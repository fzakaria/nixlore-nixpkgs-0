From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.transformers: remove requests from dependencies
Date: Fri, 23 Jan 2026 20:51:52 +0000
Message-ID: <483173.patch.e05188d7d603@nixpkgs.nixlore.dev>
In-Reply-To: <483173@nixpkgs.nixlore.dev>
References: <483173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483173/commits/e05188d7d60396b172f0536e094c481fc0806376
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't break the build because it is still a transitive
dependency. However, upstream removed the dependency from the next
release in db1e6f1e7fda38af4c4d20192bc35ac647a7a21f.
---
 pkgs/development/python-modules/transformers/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index 030aad8ae43a..dbb69708b522 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -14,7 +14,6 @@
   packaging,
   pyyaml,
   regex,
-  requests,
   tokenizers,
   safetensors,
   tqdm,
@@ -78,7 +77,6 @@ buildPythonPackage (finalAttrs: {
     packaging
     pyyaml
     regex
-    requests
     tokenizers
     safetensors
     tqdm
