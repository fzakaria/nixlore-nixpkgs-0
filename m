From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nicegui: 2.22.2 -> 2.24.0
Date: Fri, 05 Sep 2025 21:44:44 +0000
Message-ID: <440525.patch.861c4cbcb5fe@nixpkgs.nixlore.dev>
In-Reply-To: <440525@nixpkgs.nixlore.dev>
References: <440525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440525/commits/861c4cbcb5feece108d469d82bb0bbee18c383fa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zauberzeug/nicegui/compare/v2.22.2...v2.24.0

Changelog: https://github.com/zauberzeug/nicegui/releases/tag/v2.24.0
---
 pkgs/development/python-modules/nicegui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index aba43f7c77cb..88cad8e856c3 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "nicegui";
-  version = "2.22.2";
+  version = "2.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zauberzeug";
     repo = "nicegui";
     tag = "v${version}";
-    hash = "sha256-sxbQVMX7zN+sSKDzMzOpgt9WqNVF/yjOnKKzDFb3+So=";
+    hash = "sha256-1PRoaNj2c3z76IgN3NvL9BFtfeFJ2mUfQ6KGN85H7ps=";
   };
 
   pythonRelaxDeps = [ "requests" ];
