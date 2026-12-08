From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cobs: 1.2.2 -> 1.2.3
Date: Tue, 08 Dec 2026 10:11:47 +0000
Message-ID: <599153.patch.0c930ff724fd@nixpkgs.nixlore.dev>
In-Reply-To: <599153@nixpkgs.nixlore.dev>
References: <599153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599153/commits/0c930ff724fdee7bb6b7ee01d2ff6af4aa575c20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cobs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cobs/default.nix b/pkgs/development/python-modules/cobs/default.nix
index 2c9a30c7454e..b83410552cee 100644
--- a/pkgs/development/python-modules/cobs/default.nix
+++ b/pkgs/development/python-modules/cobs/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cobs";
-  version = "1.2.2";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-291eMhEdcnhvg9DCaSFdzWrGKbGsGWLGh4Ih87LKmNo=";
+    hash = "sha256-0uDByZrRBdM/GGzU6gayXjvhMPapEAwKEPh/wMEP8ps=";
   };
 
   build-system = [ setuptools ];
