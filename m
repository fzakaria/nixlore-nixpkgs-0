From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopify-spy: 0.5.0 -> 0.5.1
Date: Thu, 26 Nov 2026 09:09:22 +0000
Message-ID: <593506.patch.2d6603d3ea40@nixpkgs.nixlore.dev>
In-Reply-To: <593506@nixpkgs.nixlore.dev>
References: <593506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593506/commits/2d6603d3ea40d3121d68544f38057643359a531f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shopify-spy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shopify-spy/default.nix b/pkgs/development/python-modules/shopify-spy/default.nix
index df237365b6db..e0117c046134 100644
--- a/pkgs/development/python-modules/shopify-spy/default.nix
+++ b/pkgs/development/python-modules/shopify-spy/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shopify-spy";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndgigliotti";
     repo = "shopify-spy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SKdaibFihgTkUmdO7p3i+m3eqZpBbPwcL3yvnljdhJQ=";
+    hash = "sha256-P7ktj/I9C4OjnIzeHfK/z+/jkbgz88AG9G03qzobk2w=";
   };
 
   build-system = [ hatchling ];
