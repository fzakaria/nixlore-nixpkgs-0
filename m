From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.html5-parser: 0.4.12 -> 0.5.0
Date: Sat, 31 Oct 2026 10:56:04 +0000
Message-ID: <581344.patch.1f5422b765e8@nixpkgs.nixlore.dev>
In-Reply-To: <581344@nixpkgs.nixlore.dev>
References: <581344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581344/commits/1f5422b765e8e38867115a43ff5b9a774e051419
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kovidgoyal/html5-parser/compare/v0.4.12...v0.5.0
---
 pkgs/development/python-modules/html5-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html5-parser/default.nix b/pkgs/development/python-modules/html5-parser/default.nix
index d8756bd17b7d..a199b3bc7bba 100644
--- a/pkgs/development/python-modules/html5-parser/default.nix
+++ b/pkgs/development/python-modules/html5-parser/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "html5-parser";
-  version = "0.4.12";
+  version = "0.5.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "html5-parser";
     tag = "v${version}";
-    hash = "sha256-0Qn+To/d3+HMx+KhhgJBEHVYPOfIeBnngBraY7r4uSs=";
+    hash = "sha256-ZwgSCE7ukx+nheQJWX5Rzb8i7kmQ0TMmDx181c/60rg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
