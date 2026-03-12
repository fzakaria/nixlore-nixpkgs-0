From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cpe-search: 0.2.7 -> 0.2.8
Date: Thu, 12 Mar 2026 11:54:08 +0000
Message-ID: <499236.patch.1d42741a9539@nixpkgs.nixlore.dev>
In-Reply-To: <499236@nixpkgs.nixlore.dev>
References: <499236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499236/commits/1d42741a953964549b4b8c30c1578695c3a572c4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ra1nb0rn/cpe_search/compare/v0.2.7...v0.2.8

Changelog: https://github.com/ra1nb0rn/cpe_search/blob/v0.2.8/CHANGELOG.md
---
 pkgs/development/python-modules/cpe-search/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cpe-search/default.nix b/pkgs/development/python-modules/cpe-search/default.nix
index 5d04579c8689..b23a49dc4a08 100644
--- a/pkgs/development/python-modules/cpe-search/default.nix
+++ b/pkgs/development/python-modules/cpe-search/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cpe-search";
-  version = "0.2.7";
+  version = "0.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ra1nb0rn";
     repo = "cpe_search";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HzpUOOHNyhj4JJEtLdiGIbz4pdcMOtV5hw8qKAR5O6s=";
+    hash = "sha256-4f8+f0BZjbTcqhioYLVa6sJIcYEte5SYqQo3gY8BMEU=";
   };
 
   build-system = [ hatchling ];
