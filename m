From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hindsight-api-slim: 1.1.0 -> 1.2.1
Date: Fri, 13 Nov 2026 05:43:47 +0000
Message-ID: <587515.patch.f54e455ce159@nixpkgs.nixlore.dev>
In-Reply-To: <587515@nixpkgs.nixlore.dev>
References: <587515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587515/commits/f54e455ce1594798948f78652fae595ff8b484a3
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hindsight-api-slim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hindsight-api-slim/package.nix b/pkgs/by-name/hi/hindsight-api-slim/package.nix
index 2ac6220491dc..2fb1918dc05b 100644
--- a/pkgs/by-name/hi/hindsight-api-slim/package.nix
+++ b/pkgs/by-name/hi/hindsight-api-slim/package.nix
@@ -15,14 +15,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "hindsight-api-slim";
-  version = "1.1.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vectorize-io";
     repo = "hindsight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0+BuUhlf3mljlo9F9cVLcnOORZhMlK1mFY7Cqem6oYs=";
+    hash = "sha256-fykytEgE0dapJhDtky4zyWwXgBgiuvufPkfdbnssi8g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hindsight-api-slim";
@@ -35,13 +35,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "asyncpg"
     "opentelemetry-api"
     "opentelemetry-sdk"
     "opentelemetry-instrumentation-fastapi"
     "opentelemetry-exporter-prometheus"
     "opentelemetry-exporter-otlp-proto-http"
     "opentelemetry-semantic-conventions"
-    "regex"
     "greenlet"
   ];
 
