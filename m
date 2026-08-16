From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.daft: 0.7.23 -> 0.7.24
Date: Sun, 16 Aug 2026 07:18:16 +0000
Message-ID: <553240.patch.7258d718ac85@nixpkgs.nixlore.dev>
In-Reply-To: <553240@nixpkgs.nixlore.dev>
References: <553240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553240/commits/7258d718ac857ac015d7e9bbcf72036be1fe8d81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daft/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index 9da57044c91f..2917c3a146fa 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -79,7 +79,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "daft";
-  version = "0.7.23";
+  version = "0.7.24";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -87,12 +87,12 @@ buildPythonPackage (finalAttrs: {
     owner = "Eventual-Inc";
     repo = "Daft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SFK4iTmrXOgW/wRMs5kTQP+GcMK8W17nmMFbaXAydSU=";
+    hash = "sha256-HCqkeN9kmQTvzlPlweeE1nYPf2YjLep2RUUIFRXlGGw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-x/NOvQRqZhN7x1D/Mga/kMIAgK0bFn5Yuh3jfQPNj5Y=";
+    hash = "sha256-iKVKRI42G01yb2QQJn07hwPay2QGMyDhVeLUdwVIclQ=";
 
     # azure-sdk-for-rust omits svc/blobstorage from the services workspace
     postBuild = ''
