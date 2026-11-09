From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.teslemetry-stream: 1.2.0 -> 1.5.0
Date: Mon, 09 Nov 2026 06:52:08 +0000
Message-ID: <585285.patch.a3f97a6c1510@nixpkgs.nixlore.dev>
In-Reply-To: <585285@nixpkgs.nixlore.dev>
References: <585285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585285/commits/a3f97a6c15104079a16b41135bb92b2b94143583
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/teslemetry-stream/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/teslemetry-stream/default.nix b/pkgs/development/python-modules/teslemetry-stream/default.nix
index 8f307988a2cd..2f30eafee709 100644
--- a/pkgs/development/python-modules/teslemetry-stream/default.nix
+++ b/pkgs/development/python-modules/teslemetry-stream/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "teslemetry-stream";
-  version = "1.2.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "python-teslemetry-stream";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Dv00IXc92DRs7llGi9G+aRNnKCvGlbisuqVa5F7TD4=";
+    hash = "sha256-Xcnq6qfv7+2OIpOO+RYTRzE+CQQjH6Qu1RsIkC50SKc=";
   };
 
   build-system = [ setuptools ];
