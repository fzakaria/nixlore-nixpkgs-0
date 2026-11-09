From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.motioneye-client: 0.4.1 -> 0.4.2
Date: Mon, 09 Nov 2026 10:40:11 +0000
Message-ID: <585373.patch.87240f1dc6a9@nixpkgs.nixlore.dev>
In-Reply-To: <585373@nixpkgs.nixlore.dev>
References: <585373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585373/commits/87240f1dc6a9a7168054b42f5459717e4bf72f03
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/motioneye-project/motioneye-client/compare/v0.4.1...v0.4.2
---
 pkgs/development/python-modules/motioneye-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/motioneye-client/default.nix b/pkgs/development/python-modules/motioneye-client/default.nix
index 4300a1d81b64..916b684da1a2 100644
--- a/pkgs/development/python-modules/motioneye-client/default.nix
+++ b/pkgs/development/python-modules/motioneye-client/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "motioneye-client";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "motioneye-project";
     repo = "motioneye-client";
     rev = "v${version}";
-    hash = "sha256-YNeq0rmJWrOOW5zWAY+mshfB4EDXAXBHsC27O2EluGw=";
+    hash = "sha256-z7a3TsO+L3ouWo+gO6QPopyLQEelE/f3B8Z4kU/7WW4=";
   };
 
   postPatch = ''
