From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xz: 0.6.0 -> 0.7.0
Date: Tue, 20 Oct 2026 09:11:45 +0000
Message-ID: <576308.patch.9d14cd5e7636@nixpkgs.nixlore.dev>
In-Reply-To: <576308@nixpkgs.nixlore.dev>
References: <576308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576308/commits/9d14cd5e763696f10135f12bc1979808e9761cb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-xz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-xz/default.nix b/pkgs/development/python-modules/python-xz/default.nix
index 810b1ecbf62e..6e5ed2a98627 100644
--- a/pkgs/development/python-modules/python-xz/default.nix
+++ b/pkgs/development/python-modules/python-xz/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "python-xz";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "python_xz";
-    hash = "sha256-yNxRBweZ7p533dndIHoRzJFw6SmFQvgecYcHLg1UNHg=";
+    hash = "sha256-e29VhGEY3tRblOztiSkbA6QoSXIKIMJYZNJzNgBPMaM=";
   };
 
   build-system = [
