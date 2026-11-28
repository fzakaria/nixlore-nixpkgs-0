From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pysigma-backend-loki: 0.15.1 -> 0.17.0
Date: Sat, 28 Nov 2026 08:43:04 +0000
Message-ID: <594503.patch.10be0bb56ad6@nixpkgs.nixlore.dev>
In-Reply-To: <594503@nixpkgs.nixlore.dev>
References: <594503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594503/commits/10be0bb56ad62388cd8f9adc0b3e57552b5d3fc8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/grafana/pySigma-backend-loki/compare/v0.15.1...v0.17.0
---
 .../python-modules/pysigma-backend-loki/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-loki/default.nix b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
index dd4b8bfcff7d..8221bc15fda7 100644
--- a/pkgs/development/python-modules/pysigma-backend-loki/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-loki";
-  version = "0.15.1";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "pySigma-backend-loki";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/xci4LKDCbT9vDG/ldFUL32y3r4tXUM0g6dSE0TVHpw=";
+    hash = "sha256-/Q5XyHpvHJdX88IsAKBRj2grIKb7YXFpT6USgbPdOow=";
   };
 
   build-system = [ poetry-core ];
