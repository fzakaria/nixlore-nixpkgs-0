From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pretix.plugins.sepadebit: 2.7.0 -> 2.7.1
Date: Wed, 30 Sep 2026 16:57:26 +0000
Message-ID: <568732.patch.9305c8dddea2@nixpkgs.nixlore.dev>
In-Reply-To: <568732@nixpkgs.nixlore.dev>
References: <568732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568732/commits/9305c8dddea2bf2f79bb0e0c62ae98dd8867795f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-sepadebit/compare/v2.7.0...v2.7.1
---
 pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix b/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix
index d144f137a7d3..59b91a075a91 100644
--- a/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-sepadebit";
-  version = "2.7.0";
+  version = "2.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-sepadebit";
     tag = "v${version}";
-    hash = "sha256-Xnp7aic+Xf4wJzJbWqhsfMajT4AOQGQMIGIewJ5B37o=";
+    hash = "sha256-CHhen9rtg3tu0UtlbXzee714fVc5tU4Y1rDqdMlzPYY=";
   };
 
   build-system = [
