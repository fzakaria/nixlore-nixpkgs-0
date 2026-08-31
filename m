From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xarray-einstats: 0.10.0 -> 0.11.0
Date: Mon, 31 Aug 2026 21:52:47 +0000
Message-ID: <558583.patch.ede135e85ba0@nixpkgs.nixlore.dev>
In-Reply-To: <558583@nixpkgs.nixlore.dev>
References: <558583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558583/commits/ede135e85ba080e480bbfb4c15105916e2a9cd69
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/xarray-einstats/compare/v0.10.0...v0.11.0

Changelog: https://github.com/arviz-devs/xarray-einstats/releases/tag/v0.11.0
---
 pkgs/development/python-modules/xarray-einstats/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xarray-einstats/default.nix b/pkgs/development/python-modules/xarray-einstats/default.nix
index 754ed5140a12..075870e0d536 100644
--- a/pkgs/development/python-modules/xarray-einstats/default.nix
+++ b/pkgs/development/python-modules/xarray-einstats/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xarray-einstats";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "xarray-einstats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R/CbCaToW9U0+WqayE33gSyx5wKrhlZd7w4kjyxoxrk=";
+    hash = "sha256-mGRalZ9OSh3CtfhLy2E6LOQVBDoq8c777Q9WnyMtjpU=";
   };
 
   build-system = [ flit-core ];
