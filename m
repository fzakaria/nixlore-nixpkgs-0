From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.aiosendspin: 10.2.2 -> 11.0.0
Date: Thu, 03 Dec 2026 01:20:42 +0000
Message-ID: <596876.patch.c9ad4d79d8d2@nixpkgs.nixlore.dev>
In-Reply-To: <596876@nixpkgs.nixlore.dev>
References: <596876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596876/commits/c9ad4d79d8d25e8212d456f701826b5adc3cd719
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sendspin/aiosendspin/compare/10.2.2...11.0.0

Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/11.0.0
(cherry picked from commit 5b728e1ba0122eec06b77e6aaf13fb26e795c24b)
---
 pkgs/development/python-modules/aiosendspin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 4fb1b79cad33..7c829cb8bd18 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin";
-  version = "10.2.2";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
     tag = finalAttrs.version;
-    hash = "sha256-Y8DXmuoQHXA3dtnQVGjp0sQX3R4NYjQVU2JtpsorqRQ=";
+    hash = "sha256-MOwlHKmB8i4wXHkv+AlWeT61ClfW3uKAadv3W0qMV18=";
   };
 
   postPatch = ''
