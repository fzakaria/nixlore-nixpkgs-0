From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qcelemental: 0.51.3 -> 0.51.4
Date: Thu, 29 Oct 2026 10:25:54 +0000
Message-ID: <580454.patch.42495fdb7b59@nixpkgs.nixlore.dev>
In-Reply-To: <580454@nixpkgs.nixlore.dev>
References: <580454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580454/commits/42495fdb7b59c254813d7ddd71f979d4c22e6b9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qcelemental/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qcelemental/default.nix b/pkgs/development/python-modules/qcelemental/default.nix
index 00790dda4e80..805890a6aefe 100644
--- a/pkgs/development/python-modules/qcelemental/default.nix
+++ b/pkgs/development/python-modules/qcelemental/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qcelemental";
-  version = "0.51.3";
+  version = "0.51.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-xvHkLOyLwIVSrvukJgzp4tjas83yoBFDA5mVKL8hqg0=";
+    hash = "sha256-RQlGuV1k2IeWF6RI7t/drqkYOroghtNCTjE0UvXdlmg=";
   };
 
   build-system = [
