From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.caido-schema-proxy: 0.59.1 -> 0.60.0
Date: Mon, 30 Nov 2026 08:47:58 +0000
Message-ID: <595464.patch.fa500d14f71a@nixpkgs.nixlore.dev>
In-Reply-To: <595464@nixpkgs.nixlore.dev>
References: <595464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595464/commits/fa500d14f71a65754ca6b9e8718a24b5afd3d6a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/caido-schema-proxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caido-schema-proxy/default.nix b/pkgs/development/python-modules/caido-schema-proxy/default.nix
index cc6d55c707d6..8926c032df5c 100644
--- a/pkgs/development/python-modules/caido-schema-proxy/default.nix
+++ b/pkgs/development/python-modules/caido-schema-proxy/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "caido-schema-proxy";
-  version = "0.59.1";
+  version = "0.60.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "caido_schema_proxy";
     inherit (finalAttrs) version;
-    hash = "sha256-89TzVL1vg6bGvc2HfRtTxSiEAQfdqYdhZRmo5iIWnWo=";
+    hash = "sha256-6XURx47NKB8EB6ThqYy+UttG/40PkITg1lc7/+2qBk8=";
   };
 
   build-system = [ hatchling ];
