From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.model-checker: 1.3.9 -> 1.4.1
Date: Mon, 05 Oct 2026 04:23:07 +0000
Message-ID: <570369.patch.1b93e461f6b8@nixpkgs.nixlore.dev>
In-Reply-To: <570369@nixpkgs.nixlore.dev>
References: <570369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570369/commits/1b93e461f6b846247b42229a6610cfc2e84404ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/model-checker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/model-checker/default.nix b/pkgs/development/python-modules/model-checker/default.nix
index ed474b3a6107..f6d8bbf7f0a7 100644
--- a/pkgs/development/python-modules/model-checker/default.nix
+++ b/pkgs/development/python-modules/model-checker/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "model-checker";
-  version = "1.3.9";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "model_checker";
     inherit (finalAttrs) version;
-    hash = "sha256-DBpp+CmSgQckAC0xVLxHzqvz1uKa5USG1vdMzj4HNr0=";
+    hash = "sha256-jEOonA3kmJSW6INkUo4NVzg2Kv4V78QPEJdItYhQ31k=";
   };
 
   # z3 does not provide a dist-info, so python-runtime-deps-check will fail
