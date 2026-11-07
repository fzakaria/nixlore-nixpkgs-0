From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvo: 1.9.1 -> 1.10.0
Date: Sat, 07 Nov 2026 04:25:56 +0000
Message-ID: <584266.patch.b1ec1e8b9c45@nixpkgs.nixlore.dev>
In-Reply-To: <584266@nixpkgs.nixlore.dev>
References: <584266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584266/commits/b1ec1e8b9c45372981e846b31fb7704ff45c738d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvo/default.nix b/pkgs/development/python-modules/pyvo/default.nix
index 323c112e0073..3ac92d3f8af6 100644
--- a/pkgs/development/python-modules/pyvo/default.nix
+++ b/pkgs/development/python-modules/pyvo/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvo";
-  version = "1.9.1";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-LybJmvfDLzw0uRni0U6vGpWRQXbWk/t3aXc/OrC3mZ0=";
+    hash = "sha256-a3AEjRFLjcgnWI5XG6hL67bn621bkSGhfLMHrS/pCB4=";
   };
 
   build-system = [
