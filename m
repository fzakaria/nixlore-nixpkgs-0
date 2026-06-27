From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.data-grand-lyon-ha: 0.8.0 -> 0.9.0
Date: Sat, 27 Jun 2026 13:30:16 +0000
Message-ID: <536040.patch.696778700a7a@nixpkgs.nixlore.dev>
In-Reply-To: <536040@nixpkgs.nixlore.dev>
References: <536040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536040/commits/696778700a7aaf3a16a5829701d637dde4820ab4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/data-grand-lyon-ha/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/data-grand-lyon-ha/default.nix b/pkgs/development/python-modules/data-grand-lyon-ha/default.nix
index bfac2ea79d02..bf5d334b5b45 100644
--- a/pkgs/development/python-modules/data-grand-lyon-ha/default.nix
+++ b/pkgs/development/python-modules/data-grand-lyon-ha/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "data-grand-lyon-ha";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "Crocmagnon";
     repo = "data_grand_lyon_ha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wpn3Ou8Cm+h5uyROw+6weDYyZHvLXLNpW3aIyKnUueE=";
+    hash = "sha256-cxyfvHeX59cHuxpQEy2kUhaObm7n0EF0MZTrGw17uik=";
   };
 
   build-system = [ hatchling ];
