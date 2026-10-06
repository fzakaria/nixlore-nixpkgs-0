From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redis-om: 1.1.0 -> 1.2.0
Date: Tue, 06 Oct 2026 09:25:07 +0000
Message-ID: <570820.patch.ff34aff6fe71@nixpkgs.nixlore.dev>
In-Reply-To: <570820@nixpkgs.nixlore.dev>
References: <570820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570820/commits/ff34aff6fe7194e387d762c318c122233e734cf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redis-om/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redis-om/default.nix b/pkgs/development/python-modules/redis-om/default.nix
index 70c1d2d5334e..dd923a48d3d0 100644
--- a/pkgs/development/python-modules/redis-om/default.nix
+++ b/pkgs/development/python-modules/redis-om/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "redis-om";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-om-python";
     tag = "v${version}";
-    hash = "sha256-qjGrhEINW9p2Rd3O5WI4QKYcj8tn/FI3pjnhI1k3mmc=";
+    hash = "sha256-hpDGF+9YiJSCOSUrulE5iCG/YL5xlAWNxZcadOp3XBM=";
   };
 
   pythonRelaxDeps = [
