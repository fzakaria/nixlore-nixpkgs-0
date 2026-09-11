From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cometx: 3.6.9 -> 3.6.10
Date: Fri, 11 Sep 2026 08:22:30 +0000
Message-ID: <562208.patch.8b4556c8229c@nixpkgs.nixlore.dev>
In-Reply-To: <562208@nixpkgs.nixlore.dev>
References: <562208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562208/commits/8b4556c8229c7ed4ab62713bf9f0f11ee762f8a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cometx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cometx/default.nix b/pkgs/development/python-modules/cometx/default.nix
index 6d55eca07aee..12efee6c3e31 100644
--- a/pkgs/development/python-modules/cometx/default.nix
+++ b/pkgs/development/python-modules/cometx/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cometx";
-  version = "3.6.9";
+  version = "3.6.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "comet-ml";
     repo = "cometx";
     tag = finalAttrs.version;
-    hash = "sha256-pt+aa4FgPl7Rm+Xr0AglSZtmbXx8cOeh5xTptLHmMF0=";
+    hash = "sha256-JOyeIbbTJ3nFHFxratOyBF50f8QGP5XSn+dKa02S+8s=";
   };
 
   build-system = [ setuptools ];
