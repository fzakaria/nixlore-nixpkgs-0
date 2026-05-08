From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dep-scan: 6.1.0 -> 6.2.0
Date: Fri, 08 May 2026 14:30:25 +0000
Message-ID: <518081.patch.c131def2a8a5@nixpkgs.nixlore.dev>
In-Reply-To: <518081@nixpkgs.nixlore.dev>
References: <518081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518081/commits/c131def2a8a56055f422c645d3e757c74a882c15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/owasp-dep-scan/dep-scan/compare/v6.1.0...v6.2.0

Changelog:
https://github.com/owasp-dep-scan/dep-scan/releases/tag/v6.2.0
---
 pkgs/by-name/de/dep-scan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 00d3025d725e..cb7a0be4f477 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dep-scan";
-  version = "6.1.0";
+  version = "6.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "owasp-dep-scan";
     repo = "dep-scan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Drp9DIu4ORNDMqYnCU7CJYpD65RW0da1g4bUIXlPfBA=";
+    hash = "sha256-pMqEzJhGVmLhy4HJE6O/doYGMPiys7KqM5jW5pJI6sU=";
   };
 
   build-system = with python3Packages; [ setuptools ];
