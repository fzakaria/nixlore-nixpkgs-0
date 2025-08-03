From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nicegui: 2.22.0 -> 2.22.1
Date: Sun, 03 Aug 2025 06:33:57 +0000
Message-ID: <430539.patch.ca5f051bb14f@nixpkgs.nixlore.dev>
In-Reply-To: <430539@nixpkgs.nixlore.dev>
References: <430539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430539/commits/ca5f051bb14f7145af5aef368b33794e7c58bf68
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zauberzeug/nicegui/compare/refs/tags/v2.22.0...refs/tags/v2.22.1

Changelog: https://github.com/zauberzeug/nicegui/releases/tag/v2.22.1
---
 pkgs/development/python-modules/nicegui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index 0bfd8dbc4aba..618815b655b8 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "nicegui";
-  version = "2.22.0";
+  version = "2.22.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zauberzeug";
     repo = "nicegui";
     tag = "v${version}";
-    hash = "sha256-NzczF8Tth1qTc36xu+wsSYxJyHde6kEtVvI/5rKbHqQ=";
+    hash = "sha256-v9ELS0EzmqbaUhyqKidvN7UvvCHwBne2QkJJmTkheBg=";
   };
 
   pythonRelaxDeps = [ "requests" ];
