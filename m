From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tesla-protocol: 4.0.1 -> 6.3.0
Date: Sat, 14 Nov 2026 09:06:33 +0000
Message-ID: <588034.patch.b7d3e06f5e98@nixpkgs.nixlore.dev>
In-Reply-To: <588034@nixpkgs.nixlore.dev>
References: <588034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588034/commits/b7d3e06f5e98fbbbce1e25861dc253e098275958
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Teslemetry/tesla-protocol/compare/@teslemetry/tesla-protocol@4.0.1...@teslemetry/tesla-protocol@6.3.0

Changelog: https://github.com/Teslemetry/tesla-protocol/releases/tag/@teslemetry/tesla-protocol@6.3.0
---
 pkgs/development/python-modules/tesla-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-protocol/default.nix b/pkgs/development/python-modules/tesla-protocol/default.nix
index a2e9c1ebcb9c..01f4846d809b 100644
--- a/pkgs/development/python-modules/tesla-protocol/default.nix
+++ b/pkgs/development/python-modules/tesla-protocol/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tesla-protocol";
-  version = "4.0.1";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "tesla-protocol";
     tag = "@teslemetry/tesla-protocol@${finalAttrs.version}";
-    hash = "sha256-bW3AHgs/Eacml1FBBWUpTkwxFJqvF352o0O4nxxItLc=";
+    hash = "sha256-UTjCeYvTNTcjlZ2Wbwyd9h6YtGaVvu4l0IrQeCTLZ9Y=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python";
