From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zamg: 0.5.1 -> 0.6.0
Date: Sat, 28 Nov 2026 08:24:09 +0000
Message-ID: <594494.patch.bd433cc10aea@nixpkgs.nixlore.dev>
In-Reply-To: <594494@nixpkgs.nixlore.dev>
References: <594494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594494/commits/bd433cc10aea4cb3f33c985c3543a7b2c2aa57a7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/killer0071234/python-zamg/compare/v0.5.1...v0.6.0

Changelog: https://github.com/killer0071234/python-zamg/releases/tag/v0.6.0
---
 pkgs/development/python-modules/zamg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zamg/default.nix b/pkgs/development/python-modules/zamg/default.nix
index 8173b49857d2..b5d6f87d721a 100644
--- a/pkgs/development/python-modules/zamg/default.nix
+++ b/pkgs/development/python-modules/zamg/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "zamg";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "killer0071234";
     repo = "python-zamg";
     tag = "v${version}";
-    hash = "sha256-CbneCtCPUjIkVbkQbaEOw2A51uAIzYELt6MrbnUNvqI=";
+    hash = "sha256-sGU+fKgEVXtCAFZlTT2Vl1oLVwVJ1t+8s/U6NrnLy20=";
   };
 
   pythonRelaxDeps = [ "async-timeout" ];
