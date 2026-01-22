From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.essent-dynamic-pricing: 0.2.7 -> 0.3.1
Date: Thu, 22 Jan 2026 00:47:01 +0000
Message-ID: <482489.patch.10c50b1eb9ba@nixpkgs.nixlore.dev>
In-Reply-To: <482489@nixpkgs.nixlore.dev>
References: <482489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482489/commits/10c50b1eb9ba57600a6a91138f99b10962b04d75
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaapp/py-essent-dynamic-pricing/compare/0.2.7...v0.3.1

Changelog: https://github.com/jaapp/py-essent-dynamic-pricing/releases/tag/v0.3.1
---
 .../python-modules/essent-dynamic-pricing/default.nix      | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/essent-dynamic-pricing/default.nix b/pkgs/development/python-modules/essent-dynamic-pricing/default.nix
index 73e8eb909fbf..b30e6a2dccce 100644
--- a/pkgs/development/python-modules/essent-dynamic-pricing/default.nix
+++ b/pkgs/development/python-modules/essent-dynamic-pricing/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "essent-dynamic-pricing";
-  version = "0.2.7";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jaapp";
     repo = "py-essent-dynamic-pricing";
-    tag = version;
-    hash = "sha256-jYSyFZ4b6zyfIvT9KkvffH2CteHgy844O76UjUcaTq0=";
+    tag = "v${version}";
+    hash = "sha256-98dh9XNXIVDI0w0/RqEGnDbDpQQoaZz/TvMIl6t3c3o=";
   };
 
   build-system = [ hatchling ];
@@ -36,6 +36,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/jaapp/py-essent-dynamic-pricing/releases/tag/${src.tag}";
     description = "Async client for Essent dynamic energy prices";
     homepage = "https://github.com/jaapp/py-essent-dynamic-pricing";
     license = lib.licenses.mit;
