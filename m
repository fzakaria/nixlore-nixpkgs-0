From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.caido-schema-proxy: 0.59.0 -> 0.59.1
Date: Fri, 06 Nov 2026 08:29:33 +0000
Message-ID: <583921.patch.e26b1e59943e@nixpkgs.nixlore.dev>
In-Reply-To: <583921@nixpkgs.nixlore.dev>
References: <583921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583921/commits/e26b1e59943e37d1680299e9771d1357a360242d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/caido-schema-proxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caido-schema-proxy/default.nix b/pkgs/development/python-modules/caido-schema-proxy/default.nix
index 937cc61227f7..f9f6bce409d0 100644
--- a/pkgs/development/python-modules/caido-schema-proxy/default.nix
+++ b/pkgs/development/python-modules/caido-schema-proxy/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "caido-schema-proxy";
-  version = "0.59.0";
+  version = "0.59.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "caido_schema_proxy";
     inherit (finalAttrs) version;
-    hash = "sha256-+Cqothi0ubsTVPLX6r2iHW/BhvOx5oLSwTpIkiCK3zY=";
+    hash = "sha256-89TzVL1vg6bGvc2HfRtTxSiEAQfdqYdhZRmo5iIWnWo=";
   };
 
   build-system = [ hatchling ];
