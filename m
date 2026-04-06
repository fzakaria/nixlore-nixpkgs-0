From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.glances-api: 0.9.0 -> 0.9.1
Date: Mon, 06 Apr 2026 23:33:03 +0000
Message-ID: <507416.patch.88613e4d1e2c@nixpkgs.nixlore.dev>
In-Reply-To: <507416@nixpkgs.nixlore.dev>
References: <507416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507416/commits/88613e4d1e2c7b425642541d1e882127334ab56d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-glances-api/compare/0.9.0...0.9.1

Changelog: https://github.com/home-assistant-ecosystem/python-glances-api/releases/tag/0.9.1
---
 pkgs/development/python-modules/glances-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glances-api/default.nix b/pkgs/development/python-modules/glances-api/default.nix
index f63a3b036fe3..8ce1cea18396 100644
--- a/pkgs/development/python-modules/glances-api/default.nix
+++ b/pkgs/development/python-modules/glances-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "glances-api";
-  version = "0.9.0";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-glances-api";
     tag = version;
-    hash = "sha256-VLsNMFFt+kMxNw/81OMX4Fg/xCbQloCURmV0OxvClq8=";
+    hash = "sha256-Hi9MvqxrqYB9MbTtm8XWJ1U4KpO9aB2lAIdZbrvNEdY=";
   };
 
   build-system = [ poetry-core ];
