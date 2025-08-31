From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.asdf-standard: 1.3.0 -> 1.4.0
Date: Sun, 31 Aug 2025 15:34:28 +0000
Message-ID: <438948.patch.b26db463716c@nixpkgs.nixlore.dev>
In-Reply-To: <438948@nixpkgs.nixlore.dev>
References: <438948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438948/commits/b26db463716c5ee80eaf76d517c8c9b4054104ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/asdf-format/asdf-standard/releases/tag/1.4.0
---
 pkgs/development/python-modules/asdf-standard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asdf-standard/default.nix b/pkgs/development/python-modules/asdf-standard/default.nix
index c7355350b6e6..b456c1d6212d 100644
--- a/pkgs/development/python-modules/asdf-standard/default.nix
+++ b/pkgs/development/python-modules/asdf-standard/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "asdf-standard";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "asdf_standard";
     inherit version;
-    hash = "sha256-WViWHzmd6tIACnhyTaN/Wu6wSZp4C72a5Pw+y+Pq7WQ=";
+    hash = "sha256-DF8SHQ24fLd4DWGgh/OSxRBM4ggBbPsqEwyc6pEs/dw=";
   };
 
   build-system = [ setuptools-scm ];
