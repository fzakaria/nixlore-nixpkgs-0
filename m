From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-instrumentation-urllib3: add mocket
Date: Sun, 27 Sep 2026 21:29:59 +0000
Message-ID: <567662.patch.96b0ae40db51@nixpkgs.nixlore.dev>
In-Reply-To: <567662@nixpkgs.nixlore.dev>
References: <567662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567662/commits/96b0ae40db51f27810ae1b09132f69bb6fe9455c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation-urllib3/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
index ee2b18f00773..9bccc9526e6f 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
@@ -16,6 +16,7 @@
 
   # tests
   httpretty,
+  mocket,
   opentelemetry-test-utils,
   pytestCheckHook,
   respx,
@@ -48,6 +49,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     httpretty
+    mocket
     opentelemetry-test-utils
     pytestCheckHook
     respx
