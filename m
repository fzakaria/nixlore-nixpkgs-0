From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorchviz: fix pname to pass pythonMetadataCheckPhase
Date: Sun, 11 Oct 2026 13:37:15 +0000
Message-ID: <572813.patch.0d6c7a4a113b@nixpkgs.nixlore.dev>
In-Reply-To: <572813@nixpkgs.nixlore.dev>
References: <572813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572813/commits/0d6c7a4a113bccc00a6f41670afbdefd882209ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorchviz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorchviz/default.nix b/pkgs/development/python-modules/pytorchviz/default.nix
index f5396a6899ce..a4bad9b38c43 100644
--- a/pkgs/development/python-modules/pytorchviz/default.nix
+++ b/pkgs/development/python-modules/pytorchviz/default.nix
@@ -10,7 +10,7 @@
 }:
 
 buildPythonPackage {
-  pname = "pytorchviz";
+  pname = "torchviz";
   version = "0.0.2-unstable-2024-12-30";
   pyproject = true;
 
