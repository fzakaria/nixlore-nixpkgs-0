From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-opendata-transport: 0.6.2 -> 0.6.3
Date: Sat, 21 Nov 2026 09:26:55 +0000
Message-ID: <591218.patch.b2c136a7b27e@nixpkgs.nixlore.dev>
In-Reply-To: <591218@nixpkgs.nixlore.dev>
References: <591218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591218/commits/b2c136a7b27eeaeba0bbdf6efb32040459bb06b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-opendata-transport/compare/0.6.2...0.6.3

Changelog: https://github.com/home-assistant-ecosystem/python-opendata-transport/releases/tag/0.6.3
---
 .../python-modules/python-opendata-transport/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-opendata-transport/default.nix b/pkgs/development/python-modules/python-opendata-transport/default.nix
index 047610cca456..ddbf0ead2aa3 100644
--- a/pkgs/development/python-modules/python-opendata-transport/default.nix
+++ b/pkgs/development/python-modules/python-opendata-transport/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-opendata-transport";
-  version = "0.6.2";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-opendata-transport";
     tag = finalAttrs.version;
-    hash = "sha256-CN+zy2x+4IKdAcpa2vIrOGXW39d+anU4HGPU83dGif0=";
+    hash = "sha256-lAiEmrzv3zkg1oRc0b5b5fkGYOD4cbkXFdduQSj/zrQ=";
   };
 
   build-system = [ hatchling ];
