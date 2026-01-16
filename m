From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pynina: 0.3.6 -> 1.0.2
Date: Fri, 16 Jan 2026 20:02:10 +0000
Message-ID: <480797.patch.f020fcc4770c@nixpkgs.nixlore.dev>
In-Reply-To: <480797@nixpkgs.nixlore.dev>
References: <480797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480797/commits/f020fcc4770c63958e470f9f58b6f3b561962c81
X-GitHub-Login: fabaff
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
