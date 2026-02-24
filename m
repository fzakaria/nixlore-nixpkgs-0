From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaggle: 1.8.3 -> 2.0.1
Date: Tue, 24 Feb 2026 20:30:09 +0000
Message-ID: <493777.patch.14eb9d37a403@nixpkgs.nixlore.dev>
In-Reply-To: <493777@nixpkgs.nixlore.dev>
References: <493777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493777/commits/14eb9d37a4038e7569f64ce9db16a777dc5a5137
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaggle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index 07d04f48de9e..29144b064499 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -18,12 +18,12 @@
 
 buildPythonPackage rec {
   pname = "kaggle";
-  version = "1.8.3";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MzXaV1KuKEPDqgUjt6ftkajdVQXBnLQDH51XZRw0YQY=";
+    hash = "sha256-vwl301kWsEsPHYOR2C62UAyE0C+GBvb3T4FfEVTCTxY=";
   };
 
   build-system = [ hatchling ];
