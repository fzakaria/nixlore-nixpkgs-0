From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dtfabric: 20251118 -> 20260411
Date: Tue, 14 Apr 2026 02:01:13 +0000
Message-ID: <509788.patch.8b985df14c74@nixpkgs.nixlore.dev>
In-Reply-To: <509788@nixpkgs.nixlore.dev>
References: <509788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509788/commits/8b985df14c7487be81796758c733ae350ffb3fa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dtfabric/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dtfabric/default.nix b/pkgs/development/python-modules/dtfabric/default.nix
index 4f15cd1db584..f853f3c637b8 100644
--- a/pkgs/development/python-modules/dtfabric/default.nix
+++ b/pkgs/development/python-modules/dtfabric/default.nix
@@ -8,12 +8,12 @@
 }:
 buildPythonPackage rec {
   pname = "dtfabric";
-  version = "20251118";
+  version = "20260411";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-v2qsZtqGb40p5/Q1IGhI+prMCkuruxFB0BTMORKzmX4=";
+    hash = "sha256-0hnJJ76wpINsNXecrGCQILqixo4xUhH8dW6djq9/vH4=";
   };
 
   build-system = [ setuptools ];
