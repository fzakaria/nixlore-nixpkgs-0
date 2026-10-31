From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-multipart: 0.0.32 -> 0.0.33
Date: Sat, 31 Oct 2026 19:34:54 +0000
Message-ID: <581506.patch.9dfbed07ca03@nixpkgs.nixlore.dev>
In-Reply-To: <581506@nixpkgs.nixlore.dev>
References: <581506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581506/commits/9dfbed07ca03e9e4a117a804785489463607e178
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kludex/python-multipart/compare/0.0.32...0.0.33

Changelog: https://github.com/Kludex/python-multipart/blob/0.0.33/CHANGELOG.md
---
 pkgs/development/python-modules/python-multipart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
index 6d6790dd3f41..c2d45c0ebcc4 100644
--- a/pkgs/development/python-modules/python-multipart/default.nix
+++ b/pkgs/development/python-modules/python-multipart/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-multipart";
-  version = "0.0.32";
+  version = "0.0.33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kludex";
     repo = "python-multipart";
     tag = finalAttrs.version;
-    hash = "sha256-zw6SHzbbjyRCGfUldxdki+wKwmTAgmd9ZAu/2zU+pFw=";
+    hash = "sha256-V+ttePKNssFXfSf2FE12N7sSDLWe/mep4k2uTSfJqOA=";
   };
 
   build-system = [ hatchling ];
