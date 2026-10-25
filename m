From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.piccolo: 1.36.0 -> 1.38.0
Date: Sun, 25 Oct 2026 09:15:29 +0000
Message-ID: <578701.patch.9bc4f940bc57@nixpkgs.nixlore.dev>
In-Reply-To: <578701@nixpkgs.nixlore.dev>
References: <578701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578701/commits/9bc4f940bc573644e965eb0e46316a8f7a0d8cfb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/piccolo-orm/piccolo/compare/1.36.0...1.38.0

Changelog: https://github.com/piccolo-orm/piccolo/blob/1.38.0/CHANGES.rst
---
 pkgs/development/python-modules/piccolo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/piccolo/default.nix b/pkgs/development/python-modules/piccolo/default.nix
index 79506e6d9316..d740a9ebe1e4 100644
--- a/pkgs/development/python-modules/piccolo/default.nix
+++ b/pkgs/development/python-modules/piccolo/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "piccolo";
-  version = "1.36.0";
+  version = "1.38.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piccolo-orm";
     repo = "piccolo";
     tag = finalAttrs.version;
-    hash = "sha256-BpnFO6AL0AHwyNw+R3yRwDW9PuJYiI3f546UZN5FxwY=";
+    hash = "sha256-0Yaj60mOiHnciH4ryiKKNvnLlwonGlx201/vKS7l1Ns=";
   };
 
   build-system = [ setuptools ];
