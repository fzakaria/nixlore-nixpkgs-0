From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyworxcloud: 6.4.2 -> 6.5.0
Date: Mon, 09 Nov 2026 09:49:27 +0000
Message-ID: <585347.patch.44e75fbcee2a@nixpkgs.nixlore.dev>
In-Reply-To: <585347@nixpkgs.nixlore.dev>
References: <585347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585347/commits/44e75fbcee2a7edb3b582fba798f6730f1febca2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MTrab/pyworxcloud/compare/v6.4.2...v6.5.0

Changelog: https://github.com/MTrab/pyworxcloud/releases/tag/v6.5.0
---
 pkgs/development/python-modules/pyworxcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyworxcloud/default.nix b/pkgs/development/python-modules/pyworxcloud/default.nix
index 17c6ba8e37de..b0404c77a5f5 100644
--- a/pkgs/development/python-modules/pyworxcloud/default.nix
+++ b/pkgs/development/python-modules/pyworxcloud/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyworxcloud";
-  version = "6.4.2";
+  version = "6.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MTrab";
     repo = "pyworxcloud";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cr1zQwyavvAo9AJtTVof+Pw6BEdDAf5G+Msspx3OOZ0=";
+    hash = "sha256-KJmgSsGuV84fPWKi+TC+yBkPI4dzsjYm5Bf85bvDAcM=";
   };
 
   pythonRelaxDeps = [ "awsiotsdk" ];
