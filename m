From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.gassist-text: 0.0.14 -> 0.1.0
Date: Mon, 31 Aug 2026 21:48:17 +0000
Message-ID: <558581.patch.f5246e5da116@nixpkgs.nixlore.dev>
In-Reply-To: <558581@nixpkgs.nixlore.dev>
References: <558581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558581/commits/f5246e5da1168745edabe832a2fb473947270c2a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/gassist_text/compare/0.0.14...0.1.0

Changelog: https://github.com/tronikos/gassist_text/releases/tag/0.1.0
---
 pkgs/development/python-modules/gassist-text/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gassist-text/default.nix b/pkgs/development/python-modules/gassist-text/default.nix
index ed6815858bff..ab0487c68f18 100644
--- a/pkgs/development/python-modules/gassist-text/default.nix
+++ b/pkgs/development/python-modules/gassist-text/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "gassist-text";
-  version = "0.0.14";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "gassist_text";
     tag = version;
-    hash = "sha256-Nk2GwqColX/d1nUL+YvolLH/1g1FTDZbExhBGot/EV0=";
+    hash = "sha256-KrlStBYsE8PwAH7C7WzLezLffBFcmj/1cA0YJq/hkkU=";
   };
 
   nativeBuildInputs = [ setuptools ];
