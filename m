From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.optuna-dashboard: add missing inputs
Date: Sat, 07 Mar 2026 13:54:48 +0000
Message-ID: <497567.patch.a7d54c6ed9cb@nixpkgs.nixlore.dev>
In-Reply-To: <497567@nixpkgs.nixlore.dev>
References: <497567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497567/commits/a7d54c6ed9cbca3eb16e78eaa809428c21133dcf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/optuna-dashboard/default.nix      | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/optuna-dashboard/default.nix b/pkgs/development/python-modules/optuna-dashboard/default.nix
index fa35b83940a2..4dbf8e444aa7 100644
--- a/pkgs/development/python-modules/optuna-dashboard/default.nix
+++ b/pkgs/development/python-modules/optuna-dashboard/default.nix
@@ -1,23 +1,26 @@
 {
   lib,
   stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
   alembic,
   boto3,
   botorch,
   bottle,
+  buildPythonPackage,
   cmaes,
   colorlog,
+  fetchFromGitHub,
+  httpx,
   moto,
   numpy,
+  openai,
   optuna,
   packaging,
   plotly,
   pytestCheckHook,
-  setuptools,
+  respx,
   scikit-learn,
   scipy,
+  setuptools,
   streamlit,
   tqdm,
 }:
@@ -53,8 +56,11 @@ buildPythonPackage rec {
     pytestCheckHook
     boto3
     botorch
+    httpx
     moto
+    openai
     plotly
+    respx
     streamlit
   ];
 
