From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.add-trailing-comma: 3.2.0 -> 4.0.0
Date: Tue, 14 Oct 2025 21:32:34 +0000
Message-ID: <452071.patch.2c7a8411480b@nixpkgs.nixlore.dev>
In-Reply-To: <452071@nixpkgs.nixlore.dev>
References: <452071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452071/commits/2c7a8411480b4403c8cb3644e363d4de33c9383b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/add-trailing-comma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/add-trailing-comma/default.nix b/pkgs/development/python-modules/add-trailing-comma/default.nix
index 9b0875773dfb..e529c8e96322 100644
--- a/pkgs/development/python-modules/add-trailing-comma/default.nix
+++ b/pkgs/development/python-modules/add-trailing-comma/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "add-trailing-comma";
-  version = "3.2.0";
+  version = "4.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "asottile";
     repo = "add-trailing-comma";
     tag = "v${version}";
-    hash = "sha256-b9EHlx149NUAo9UHDZLE3BwSJY5WpxsUYi1mqz7rnHA=";
+    hash = "sha256-Ts04kjhGE0lgrHyT+EuJsVLIYU/842azG1ZUHTyFijc=";
   };
 
   build-system = [ setuptools ];
