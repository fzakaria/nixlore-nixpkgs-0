From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/48] python313Packages.pynina: 0.3.6 -> 1.0.2
Date: Wed, 04 Feb 2026 06:19:32 +0000
Message-ID: <486830.patch.1112b5a48192@nixpkgs.nixlore.dev>
In-Reply-To: <486830@nixpkgs.nixlore.dev>
References: <486830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486830/commits/1112b5a48192f5b0e92ea3102c0db79fe6e1648d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/DeerMaximum/pynina/-/releases/v1.0.2
---
 pkgs/development/python-modules/pynina/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynina/default.nix b/pkgs/development/python-modules/pynina/default.nix
index 9fa9a3ac46d2..c252e94677bf 100644
--- a/pkgs/development/python-modules/pynina/default.nix
+++ b/pkgs/development/python-modules/pynina/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pynina";
-  version = "0.3.6";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-w5iJXmOd0fqWIZnVG6zDop1t2h4B+4v0/EuwgS00LkA=";
+    hash = "sha256-ypbfvhXKu4pKr/DrWFnAhwMoqShJzWLqlA7/YQzJ9r4=";
   };
 
   pythonRelaxDeps = [ "aiohttp" ];
