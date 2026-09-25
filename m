From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdown: 6.4.1 -> 6.4.2
Date: Fri, 25 Sep 2026 09:57:03 +0000
Message-ID: <566793.patch.8fa4bb9c06fc@nixpkgs.nixlore.dev>
In-Reply-To: <566793@nixpkgs.nixlore.dev>
References: <566793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566793/commits/8fa4bb9c06fc4d24d5ace182ab6cd227a43329e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index d91f4d70756a..a1eab190b01a 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gdown";
-  version = "6.4.1";
+  version = "6.4.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-dGTS/bMbrpfK7ID+K1vI6IQA2Ip1n8Vqw3IbytLlKb4=";
+    hash = "sha256-pUVLtKLCdw+0zQEF0R/XXTSEoPZkVlaGoIqUjKrYwYg=";
   };
 
   build-system = [
