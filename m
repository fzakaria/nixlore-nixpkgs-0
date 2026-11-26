From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.karton-core: 6.1.0 -> 6.1.1
Date: Thu, 26 Nov 2026 19:57:23 +0000
Message-ID: <593803.patch.a79fcb1f6848@nixpkgs.nixlore.dev>
In-Reply-To: <593803@nixpkgs.nixlore.dev>
References: <593803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593803/commits/a79fcb1f68486a356947477ed8fa4084b312ebea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CERT-Polska/karton/compare/v6.1.0...v6.1.1

Changelog: https://github.com/CERT-Polska/karton/releases/tag/v6.1.1
---
 pkgs/development/python-modules/karton-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/karton-core/default.nix b/pkgs/development/python-modules/karton-core/default.nix
index 65de73a68e92..f22a86a02345 100644
--- a/pkgs/development/python-modules/karton-core/default.nix
+++ b/pkgs/development/python-modules/karton-core/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "karton-core";
-  version = "6.1.0";
+  version = "6.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pSk/OnymFGD5i9olApuJysoltgA70kBDAhPUosH7fE0=";
+    hash = "sha256-/IV7G6Lim7h9rFr073g7SBGbK/tCA0MNaVfYC+a6S98=";
   };
 
   build-system = [ setuptools ];
