From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.model-bakery: 1.23.3 -> 1.23.4
Date: Sat, 28 Mar 2026 16:52:59 +0000
Message-ID: <504412.patch.47fbf009798e@nixpkgs.nixlore.dev>
In-Reply-To: <504412@nixpkgs.nixlore.dev>
References: <504412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504412/commits/47fbf009798eb5023c03df249c129156462f139b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/model-bakers/model_bakery/blob/1.23.4/CHANGELOG.md
---
 pkgs/development/python-modules/model-bakery/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/model-bakery/default.nix b/pkgs/development/python-modules/model-bakery/default.nix
index a8f1cced95c7..95a80a8aded7 100644
--- a/pkgs/development/python-modules/model-bakery/default.nix
+++ b/pkgs/development/python-modules/model-bakery/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "model-bakery";
-  version = "1.23.3";
+  version = "1.23.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "model-bakers";
     repo = "model_bakery";
     tag = finalAttrs.version;
-    hash = "sha256-W5n/L5D64OCCZkVi1IFHNl/mIR1EW6PIVuvmM78kq78=";
+    hash = "sha256-jGpARFy73TAbnSE7j8p5/VtcfDe546iUgZVQIbuDkAE=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.26,<0.10.0" "uv_build"
+      --replace-fail "uv_build>=0.9.26,<0.11.0" "uv_build"
   '';
 
   build-system = [ uv-build ];
