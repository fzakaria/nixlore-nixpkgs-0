From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-sso: 0.21.1 -> 0.22.0
Date: Mon, 31 Aug 2026 21:40:15 +0000
Message-ID: <558565.patch.30d8394cdfdf@nixpkgs.nixlore.dev>
In-Reply-To: <558565@nixpkgs.nixlore.dev>
References: <558565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558565/commits/30d8394cdfdfc79209e0334f50be0ab8cf3e0475
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tomasvotava/fastapi-sso/compare/0.21.1...0.22.0

Changelog: https://github.com/tomasvotava/fastapi-sso/releases/tag/0.22.0
---
 pkgs/development/python-modules/fastapi-sso/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-sso/default.nix b/pkgs/development/python-modules/fastapi-sso/default.nix
index d82d532c9618..8b8152a16576 100644
--- a/pkgs/development/python-modules/fastapi-sso/default.nix
+++ b/pkgs/development/python-modules/fastapi-sso/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi-sso";
-  version = "0.21.1";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomasvotava";
     repo = "fastapi-sso";
     tag = finalAttrs.version;
-    hash = "sha256-/5YuHLDYLnVQc/34OdlRTCJAVL2z6MZV8stSV/tpte4=";
+    hash = "sha256-dEyM/K0ljzFERMOth4Z9iQWnksbh98KybJ8kNJ5N7ic=";
   };
 
   build-system = [ poetry-core ];
