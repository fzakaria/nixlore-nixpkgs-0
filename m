From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.stackit-iaas: 1.6.0 -> 1.9.1
Date: Sat, 21 Nov 2026 09:32:27 +0000
Message-ID: <591220.patch.9061cd6f934c@nixpkgs.nixlore.dev>
In-Reply-To: <591220@nixpkgs.nixlore.dev>
References: <591220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591220/commits/9061cd6f934ca6ffd81aea6f429124a9300c3af9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stackitcloud/stackit-sdk-python/blob/services/iaas/v1.9.1/services/iaas/CHANGELOG.md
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
