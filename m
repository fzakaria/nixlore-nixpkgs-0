From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-skip-slow: 1.0 -> 1.1.0
Date: Fri, 28 Aug 2026 13:01:34 +0000
Message-ID: <557377.patch.4f7bd612c439@nixpkgs.nixlore.dev>
In-Reply-To: <557377@nixpkgs.nixlore.dev>
References: <557377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557377/commits/4f7bd612c439e0e96dac60e96b1e0f30bfe789ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-skip-slow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-skip-slow/default.nix b/pkgs/development/python-modules/pytest-skip-slow/default.nix
index 39f70a6891a2..96293165f5ec 100644
--- a/pkgs/development/python-modules/pytest-skip-slow/default.nix
+++ b/pkgs/development/python-modules/pytest-skip-slow/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-skip-slow";
-  version = "1.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "okken";
     repo = "pytest-skip-slow";
     tag = finalAttrs.version;
-    hash = "sha256-Pn8GEHUvBJUoXrCxSxcG8H+Cm6ITmOcY1JsVj07U0jw=";
+    hash = "sha256-6S41EjP8o9MRl7XMDF/P4MrTh6AMaQ9HsPDTm345NbA=";
   };
 
   build-system = [ flit-core ];
