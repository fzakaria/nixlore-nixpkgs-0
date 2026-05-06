From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.btrees: 6.3 -> 6.5
Date: Wed, 06 May 2026 06:49:48 +0000
Message-ID: <517153.patch.057eab3c77cb@nixpkgs.nixlore.dev>
In-Reply-To: <517153@nixpkgs.nixlore.dev>
References: <517153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517153/commits/057eab3c77cb8d09c40dfc902d628bb8dd0550a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btrees/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/btrees/default.nix b/pkgs/development/python-modules/btrees/default.nix
index 44c72f99228e..be61b780e45f 100644
--- a/pkgs/development/python-modules/btrees/default.nix
+++ b/pkgs/development/python-modules/btrees/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "btrees";
-  version = "6.3";
+  version = "6.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Fga9/6erKMaACYRUC2le7oSPbhWwFF2Fj/SwxiZOjtI=";
+    hash = "sha256-GHbK0OvKw/aNrc3KgBjqbLdrM0+Zkac6qFy7DLj9jPA=";
   };
 
   build-system = [ setuptools ];
