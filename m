From: "Alejandro Pinar Ruiz" <alejandropinarruiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.semgrep: use mcp_1 for the fastmcp import
Date: Fri, 30 Oct 2026 07:37:11 +0000
Message-ID: <580821.patch.a3753151b421@nixpkgs.nixlore.dev>
In-Reply-To: <580821@nixpkgs.nixlore.dev>
References: <580821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580821/commits/a3753151b4218f736b801c1486d76974d9410d3f
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semgrep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index c3a07f8ed4c0..00c9a7e49754 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -20,7 +20,7 @@
   exceptiongroup,
   glom,
   jsonschema,
-  mcp,
+  mcp_1,
   opentelemetry-api,
   opentelemetry-exporter-otlp-proto-http,
   opentelemetry-instrumentation-requests,
@@ -134,7 +134,7 @@ buildPythonPackage (finalAttrs: {
     exceptiongroup
     glom
     jsonschema
-    mcp
+    mcp_1
     opentelemetry-api
     opentelemetry-exporter-otlp-proto-http
     opentelemetry-instrumentation-requests
