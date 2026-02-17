From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cpe-search: 0.2.6 -> 0.2.7
Date: Tue, 17 Feb 2026 11:46:43 +0000
Message-ID: <491370.patch.861829c92333@nixpkgs.nixlore.dev>
In-Reply-To: <491370@nixpkgs.nixlore.dev>
References: <491370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491370/commits/861829c923337d16d3c2cc85efbbdab2f96f1caa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ra1nb0rn/cpe_search/compare/v0.2.6...v0.2.7

Changelog: https://github.com/ra1nb0rn/cpe_search/blob/v0.2.7/CHANGELOG.md
---
 pkgs/development/python-modules/cpe-search/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cpe-search/default.nix b/pkgs/development/python-modules/cpe-search/default.nix
index b9596d75d524..5d04579c8689 100644
--- a/pkgs/development/python-modules/cpe-search/default.nix
+++ b/pkgs/development/python-modules/cpe-search/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cpe-search";
-  version = "0.2.6";
+  version = "0.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ra1nb0rn";
     repo = "cpe_search";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S6VmFy5JSp/yjTjz6VibGGf+49rfhKv9kXM6LPUTnT4=";
+    hash = "sha256-HzpUOOHNyhj4JJEtLdiGIbz4pdcMOtV5hw8qKAR5O6s=";
   };
 
   build-system = [ hatchling ];
