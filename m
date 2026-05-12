From: "gquetel" <quetel.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.mlflow: add gquetel to maintainers
Date: Tue, 12 May 2026 11:42:14 +0000
Message-ID: <519345.patch.cb52e5fc59df@nixpkgs.nixlore.dev>
In-Reply-To: <519345@nixpkgs.nixlore.dev>
References: <519345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519345/commits/cb52e5fc59df44845f9620eed9aed8fc2c8e0ced
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlflow/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 6804cae7e86a..65baefc85c0f 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -96,6 +96,7 @@ buildPythonPackage (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       GaetanLepage
+      gquetel
     ];
   };
 })
