From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gwcs: 1.0.1 -> 1.0.3
Date: Sun, 25 Oct 2026 09:16:44 +0000
Message-ID: <578707.patch.4ee497970a3f@nixpkgs.nixlore.dev>
In-Reply-To: <578707@nixpkgs.nixlore.dev>
References: <578707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578707/commits/4ee497970a3f79eba7993e52f9e482befb7b9c3a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spacetelescope/gwcs/compare/1.0.1...1.0.3

Changelog: https://github.com/spacetelescope/gwcs/blob/1.0.3/CHANGES.rst
---
 pkgs/development/python-modules/gwcs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gwcs/default.nix b/pkgs/development/python-modules/gwcs/default.nix
index d808f4bdd6bc..128316741bcc 100644
--- a/pkgs/development/python-modules/gwcs/default.nix
+++ b/pkgs/development/python-modules/gwcs/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gwcs";
-  version = "1.0.1";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spacetelescope";
     repo = "gwcs";
     tag = finalAttrs.version;
-    hash = "sha256-0iUnapBn8yDCx1tqHD10Ljid15yBuqlICyFuva2LNPk=";
+    hash = "sha256-Wh+3xVjXjTSlmlZuia2Jclj6tzjqlYDQ+giocGEkyAE=";
   };
 
   postPatch = ''
