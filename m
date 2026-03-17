From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipyparallel: 9.0.2 -> 9.1.0
Date: Tue, 17 Mar 2026 22:52:47 +0000
Message-ID: <500856.patch.82d490a68eb5@nixpkgs.nixlore.dev>
In-Reply-To: <500856@nixpkgs.nixlore.dev>
References: <500856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500856/commits/82d490a68eb5983ed3e96bb128dfcac9cc50cd6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipyparallel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipyparallel/default.nix b/pkgs/development/python-modules/ipyparallel/default.nix
index 23c79b1faa3b..37c7fe71ed9d 100644
--- a/pkgs/development/python-modules/ipyparallel/default.nix
+++ b/pkgs/development/python-modules/ipyparallel/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "ipyparallel";
-  version = "9.0.2";
+  version = "9.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2ZLt1pipnUXy2QWa8cmujwhtGu7bPoBDYCmi8o0Gn4M=";
+    hash = "sha256-7MgaG/0mgetXHjYYOdXe/L7sWDrj7gUDvIOwZhBriM0=";
   };
 
   # We do not need the jupyterlab build dependency, because we do not need to
