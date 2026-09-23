From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opower: 0.21.0 -> 0.22.1
Date: Wed, 23 Sep 2026 23:02:57 +0000
Message-ID: <566349.patch.30d1d5c89134@nixpkgs.nixlore.dev>
In-Reply-To: <566349@nixpkgs.nixlore.dev>
References: <566349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566349/commits/30d1d5c891346c590e43fbbe9b32a8b88fb22f26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/opower/compare/v0.21.0...v0.22.1

Changelog: https://github.com/tronikos/opower/releases/tag/v0.22.1
---
 pkgs/development/python-modules/opower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
index 9678dbdecaf3..aab506749662 100644
--- a/pkgs/development/python-modules/opower/default.nix
+++ b/pkgs/development/python-modules/opower/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opower";
-  version = "0.21.0";
+  version = "0.22.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "opower";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TzhAwEk4Puch/LWHpizNCdkjwaXyG4tN9x31ZuyWEKc=";
+    hash = "sha256-lBsUB0gRcAScfJ3j/cVlYI5bmDnTacvtubz07w1qRbY=";
   };
 
   build-system = [ setuptools ];
