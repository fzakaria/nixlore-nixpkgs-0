From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pylutron-caseta: 0.29.0 -> 0.30.1
Date: Sat, 24 Oct 2026 22:38:20 +0000
Message-ID: <578549.patch.f65361706a5c@nixpkgs.nixlore.dev>
In-Reply-To: <578549@nixpkgs.nixlore.dev>
References: <578549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578549/commits/f65361706a5cf6b528d0c5eeb398a51862a3390b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gurumitts/pylutron-caseta/compare/v0.29.0...v0.30.1

Changelog: https://github.com/gurumitts/pylutron-caseta/blob/v0.30.1/CHANGELOG.md
---
 pkgs/development/python-modules/pylutron-caseta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylutron-caseta/default.nix b/pkgs/development/python-modules/pylutron-caseta/default.nix
index 34fd2777f6ba..49f6d0d40dc0 100644
--- a/pkgs/development/python-modules/pylutron-caseta/default.nix
+++ b/pkgs/development/python-modules/pylutron-caseta/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylutron-caseta";
-  version = "0.29.0";
+  version = "0.30.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gurumitts";
     repo = "pylutron-caseta";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YGdx/WQLM7Dglo4FSEr+QJDKTf7Dyn8V3qSFWNlEu00=";
+    hash = "sha256-pc1GzW0sMhR3B3DOWbkDinD+stGUgloR+xWaaEB8M0E=";
   };
 
   build-system = [ hatchling ];
