From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.appimage: 1.0.0 -> 1.2.0
Date: Fri, 08 May 2026 14:30:52 +0000
Message-ID: <518083.patch.45de457e570d@nixpkgs.nixlore.dev>
In-Reply-To: <518083@nixpkgs.nixlore.dev>
References: <518083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518083/commits/45de457e570dad1f8e8e0dd3ae024751e5f57f81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ssh-mitm/appimage/compare/1.0.0...1.2.0

Changelog: https://github.com/ssh-mitm/appimage/blob/refs/tags/1.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/appimage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/appimage/default.nix b/pkgs/development/python-modules/appimage/default.nix
index aad575380e85..9add94c48624 100644
--- a/pkgs/development/python-modules/appimage/default.nix
+++ b/pkgs/development/python-modules/appimage/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "appimage";
-  version = "1.0.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ssh-mitm";
     repo = "appimage";
     tag = version;
-    hash = "sha256-d8LwZ4iZ+fwFaBP/IFoKImI/TsYtVD0rllbYN9XP/es=";
+    hash = "sha256-aL0JcA6R2FUMcXykbXaSaUEz1ERs3iKh4c0cbRAClSY=";
   };
 
   build-system = [ hatchling ];
