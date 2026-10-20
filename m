From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-iaas: 1.6.0 -> 1.9.1
Date: Tue, 20 Oct 2026 20:58:49 +0000
Message-ID: <576549.patch.7e8d08239b8d@nixpkgs.nixlore.dev>
In-Reply-To: <576549@nixpkgs.nixlore.dev>
References: <576549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576549/commits/7e8d08239b8dc47e348b3ebbaf217b9ac5347c2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stackit-iaas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-iaas/default.nix b/pkgs/development/python-modules/stackit-iaas/default.nix
index 2e283bc7b75e..a9aacbffbfb2 100644
--- a/pkgs/development/python-modules/stackit-iaas/default.nix
+++ b/pkgs/development/python-modules/stackit-iaas/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-iaas";
-  version = "1.6.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "stackit_iaas";
     inherit (finalAttrs) version;
-    hash = "sha256-E3qmdQnVagEGHwKJYt1ViAWp4SO81a6tc4qXiqE0uXU=";
+    hash = "sha256-jLjdcQljmkt1IqhCBVSX80zhyfRuS9oSlF69dFeFbvY=";
   };
 
   build-system = [ hatchling ];
