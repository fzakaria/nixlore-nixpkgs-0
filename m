From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradio: use mcp_1 and unmark broken
Date: Sat, 24 Oct 2026 19:55:42 +0000
Message-ID: <578477.patch.a077bb6d821d@nixpkgs.nixlore.dev>
In-Reply-To: <578477@nixpkgs.nixlore.dev>
References: <578477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578477/commits/a077bb6d821d86178f29e6e813b44338f9f4815c
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradio/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index ede774967a31..e21dddd7c766 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -66,7 +66,7 @@
   gradio-pdf,
   ffmpeg,
   ipython,
-  mcp,
+  mcp_1,
   polars,
   pytest-asyncio,
   respx,
@@ -178,7 +178,7 @@ buildPythonPackage (finalAttrs: {
     gradio-pdf
     hypothesis
     ipython
-    mcp
+    mcp_1
     polars
     pytest-asyncio
     pytestCheckHook
@@ -483,7 +483,6 @@ buildPythonPackage (finalAttrs: {
   };
 
   meta = {
-    broken = lib.versionAtLeast mcp.version "2"; # https://github.com/gradio-app/gradio/pull/13921
     homepage = "https://www.gradio.app/";
     changelog = "https://github.com/gradio-app/gradio/releases/tag/${finalAttrs.src.tag}";
     description = "Python library for easily interacting with trained machine learning models";
