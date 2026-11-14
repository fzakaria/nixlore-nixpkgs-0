From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tesla-fleet-api: 1.19.0 -> 1.23.1
Date: Sat, 14 Nov 2026 09:06:34 +0000
Message-ID: <588034.patch.85b1a92e53ad@nixpkgs.nixlore.dev>
In-Reply-To: <588034@nixpkgs.nixlore.dev>
References: <588034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588034/commits/85b1a92e53ad8cc9ed96076ce55f812918e0696a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Teslemetry/python-tesla-fleet-api/releases/tag/v1.23.1
---
 pkgs/development/python-modules/tesla-fleet-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-fleet-api/default.nix b/pkgs/development/python-modules/tesla-fleet-api/default.nix
index a7d3f897802b..e2b47f431cf1 100644
--- a/pkgs/development/python-modules/tesla-fleet-api/default.nix
+++ b/pkgs/development/python-modules/tesla-fleet-api/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tesla-fleet-api";
-  version = "1.19.0";
+  version = "1.23.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "python-tesla-fleet-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OCkiF1PJ+FqPFBiRomI9Irnx7GeFdRXHqDTGCrELZaw=";
+    hash = "sha256-N6sZBR0RlPyTw8VccbD7K1KKtsLxDT+fiEHngy2eVK8=";
   };
 
   build-system = [ setuptools ];
