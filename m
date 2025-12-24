From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylxd: 2.3.2 -> 2.3.7
Date: Wed, 24 Dec 2025 07:39:18 +0000
Message-ID: <473798.patch.a9285f81c86c@nixpkgs.nixlore.dev>
In-Reply-To: <473798@nixpkgs.nixlore.dev>
References: <473798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473798/commits/a9285f81c86cd90cbe1edbfd7ceead2f24c03617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylxd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylxd/default.nix b/pkgs/development/python-modules/pylxd/default.nix
index f85e83f37d7a..ced05579591c 100644
--- a/pkgs/development/python-modules/pylxd/default.nix
+++ b/pkgs/development/python-modules/pylxd/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "pylxd";
-  version = "2.3.2";
+  version = "2.3.7";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "pylxd";
     tag = version;
-    hash = "sha256-Q4GMz7HFpJNPYlYgLhE0a7mVCwNpdbw4XVcUGQ2gUJ0=";
+    hash = "sha256-UbDkau3TLwFxWZxJGNF5hgtGn6JgVq5L2CvUgnb4IC8=";
   };
 
   pythonRelaxDeps = [ "urllib3" ];
