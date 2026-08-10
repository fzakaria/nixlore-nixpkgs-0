From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.-openinference-instrumentation-openai: 0.1.52 -> 0.1.54
Date: Mon, 10 Aug 2026 17:44:08 +0000
Message-ID: <551214.patch.13c501fb9c9c@nixpkgs.nixlore.dev>
In-Reply-To: <551214@nixpkgs.nixlore.dev>
References: <551214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551214/commits/13c501fb9c9cc0c8c1a8207dba2cef9a3a52f178
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openinference-instrumentation-openai/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix b/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix
index 31a804841153..60e327ed4294 100644
--- a/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix
+++ b/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openinference-instrumentation-openai";
-  version = "0.1.52";
+  version = "0.1.54";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Arize-ai";
     repo = "openinference";
     tag = "python-openinference-instrumentation-openai-v${finalAttrs.version}";
-    hash = "sha256-wmwqmN/rN521TaXVZfkaRzHPVhANSgKaBVc4rhXgIII=";
+    hash = "sha256-rEF7Ijx3Zo3NHywFJFa5+QpXZjIWOvkQBie+54v/f8A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python/instrumentation/${finalAttrs.pname}";
