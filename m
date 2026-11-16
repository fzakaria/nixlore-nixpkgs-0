From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.python-multipart: 0.0.33 -> 0.0.34
Date: Mon, 16 Nov 2026 08:25:15 +0000
Message-ID: <588926.patch.b5f7c0544387@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/b5f7c054438727e6552dbab8e45f9d540e32d966
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kludex/python-multipart/compare/0.0.33...0.0.34

Changelog: https://github.com/Kludex/python-multipart/blob/0.0.34/CHANGELOG.md
---
 pkgs/development/python-modules/python-multipart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
index c2d45c0ebcc4..b8a5f5ce422e 100644
--- a/pkgs/development/python-modules/python-multipart/default.nix
+++ b/pkgs/development/python-modules/python-multipart/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-multipart";
-  version = "0.0.33";
+  version = "0.0.34";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kludex";
     repo = "python-multipart";
     tag = finalAttrs.version;
-    hash = "sha256-V+ttePKNssFXfSf2FE12N7sSDLWe/mep4k2uTSfJqOA=";
+    hash = "sha256-yZgoUykuPrqEqjnbzbLBoIxk1DXVsK3osyEjnvIoato=";
   };
 
   build-system = [ hatchling ];
