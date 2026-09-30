From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyspnego: 0.12.2 -> 0.12.3
Date: Wed, 30 Sep 2026 10:47:28 +0000
Message-ID: <568577.patch.f3579c821d34@nixpkgs.nixlore.dev>
In-Reply-To: <568577@nixpkgs.nixlore.dev>
References: <568577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568577/commits/f3579c821d349c90493f74dc653776556d7f4d78
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jborean93/pyspnego/compare/v0.12.2...v0.12.3

Changelog: https://github.com/jborean93/pyspnego/blob/v0.12.3/CHANGELOG.md
---
 pkgs/development/python-modules/pyspnego/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
index a3c93da3ac25..1c6682f6254b 100644
--- a/pkgs/development/python-modules/pyspnego/default.nix
+++ b/pkgs/development/python-modules/pyspnego/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyspnego";
-  version = "0.12.2";
+  version = "0.12.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jborean93";
     repo = "pyspnego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bNmcFVD6mMOaSe3eXWwoD1+yOQf7IrsEtCOWLXu4r30=";
+    hash = "sha256-WUxIYAHkDUV6rYkKLB6yAauLuZS19lD7I+24hE5BLaw=";
   };
 
   build-system = [ setuptools ];
