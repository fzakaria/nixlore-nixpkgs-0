From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.caio: 0.12.9 -> 0.12.10
Date: Sat, 24 Oct 2026 16:48:03 +0000
Message-ID: <578381.patch.024323b91b4e@nixpkgs.nixlore.dev>
In-Reply-To: <578381@nixpkgs.nixlore.dev>
References: <578381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578381/commits/024323b91b4ed8d422785a9422a477944fcca88f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mosquito/caio/compare/0.12.9...0.12.10

Changelog: https://github.com/mosquito/caio/releases/tag/0.12.10
---
 pkgs/development/python-modules/caio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index 303a38350ab6..ede6dee15620 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "caio";
-  version = "0.12.9";
+  version = "0.12.10";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mosquito";
     repo = "caio";
     tag = finalAttrs.version;
-    hash = "sha256-uP4g9dq+eIG6mYJM+/vJthMFSyuRLjaIYp77hTf9Yog=";
+    hash = "sha256-MVjvXdvJU3PN1veklNNO+ZhqCVq24LoRcl84diWbCso=";
   };
 
   postPatch = ''
