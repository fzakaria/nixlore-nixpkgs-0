From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.opentelemetry-semantic-conventions-ai: 0.4.15 -> 0.5.1
Date: Sun, 28 Jun 2026 16:02:22 +0000
Message-ID: <536350.patch.6438670b44d3@nixpkgs.nixlore.dev>
In-Reply-To: <536350@nixpkgs.nixlore.dev>
References: <536350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536350/commits/6438670b44d366fadc1192d9c88668bfa3ae9e62
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-semantic-conventions-ai/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
index b282e160d6ea..4022a30b5622 100644
--- a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
@@ -8,7 +8,7 @@
   pytestCheckHook,
 }:
 let
-  version = "0.4.15";
+  version = "0.5.1";
 in
 buildPythonPackage {
   pname = "opentelemetry-semantic-conventions-ai";
@@ -18,7 +18,7 @@ buildPythonPackage {
   src = fetchPypi {
     pname = "opentelemetry_semantic_conventions_ai";
     inherit version;
-    hash = "sha256-Et4XLR4R0hxugrv1eMfopxNYmn/adq+e14VjJWSii4E=";
+    hash = "sha256-FTkGIA2MHS+OCb142+9SaRYCPehaw9qzWRK/r7af8Ew=";
   };
 
   build-system = [ hatchling ];
