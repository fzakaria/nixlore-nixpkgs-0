From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.optype: 0.14.0 -> 0.14.0-unstable-2025-11-10
Date: Tue, 25 Nov 2025 17:42:40 +0000
Message-ID: <465001.patch.77dcdbb680af@nixpkgs.nixlore.dev>
In-Reply-To: <465001@nixpkgs.nixlore.dev>
References: <465001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465001/commits/77dcdbb680afeb59c6479c2e5e14e89e4a123f56
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream updated `uv_build` on `master`.

(cherry picked from commit 555fb582e11bc72affb9a1c24b244a6eedd404af)
---
 pkgs/development/python-modules/optype/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/optype/default.nix b/pkgs/development/python-modules/optype/default.nix
index acf01ae469ba..22eec60da22c 100644
--- a/pkgs/development/python-modules/optype/default.nix
+++ b/pkgs/development/python-modules/optype/default.nix
@@ -11,16 +11,16 @@
   pythonOlder,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "optype";
-  version = "0.14.0";
+  version = "0.14.0-unstable-2025-11-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jorenham";
     repo = "optype";
-    tag = "v${version}";
-    hash = "sha256-0CE6dU4Vt3UP8ZfNcmP2Th7ixceCa0ItYUmNcEU7mgw=";
+    rev = "5f16def3546222caf81a3411a27b007a00819172";
+    hash = "sha256-52cY+u0wjhJFQDLsjND/h6cfln4rCTtcy+HqaoH/re0=";
   };
 
   disabled = pythonOlder "3.11";
