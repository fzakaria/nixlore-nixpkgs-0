From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tplink-omada-client: 1.5.3 -> 1.5.5
Date: Mon, 09 Feb 2026 23:04:55 +0000
Message-ID: <488892.patch.565a67e1fac0@nixpkgs.nixlore.dev>
In-Reply-To: <488892@nixpkgs.nixlore.dev>
References: <488892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488892/commits/565a67e1fac0857db9a98eda23f16dcb14a2e83e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MarkGodwin/tplink-omada-api/releases/tag/release%2Fv1.5.5
---
 .../python-modules/tplink-omada-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tplink-omada-client/default.nix b/pkgs/development/python-modules/tplink-omada-client/default.nix
index dbcf47cd39d1..269d10cd46a7 100644
--- a/pkgs/development/python-modules/tplink-omada-client/default.nix
+++ b/pkgs/development/python-modules/tplink-omada-client/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "tplink-omada-client";
-  version = "1.5.3";
+  version = "1.5.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "tplink_omada_client";
     inherit version;
-    hash = "sha256-JcH39WqEk0HNQIQ6jiN2Ml3PEX+mNLBVSaRENiut29A=";
+    hash = "sha256-uefZ1MIt0xuLo1JZEYIJhrwY4V8KG0Rb16+ZY7PwEwI=";
   };
 
   build-system = [ hatchling ];
