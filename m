From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyipv8: 3.1 -> 3.2
Date: Mon, 23 Feb 2026 04:33:36 +0000
Message-ID: <493211.patch.7c329066fab1@nixpkgs.nixlore.dev>
In-Reply-To: <493211@nixpkgs.nixlore.dev>
References: <493211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493211/commits/7c329066fab1f6369e22865cbe97f621636765fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyipv8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyipv8/default.nix b/pkgs/development/python-modules/pyipv8/default.nix
index b9f12bf7e439..551867d1eb85 100644
--- a/pkgs/development/python-modules/pyipv8/default.nix
+++ b/pkgs/development/python-modules/pyipv8/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "pyipv8";
-  version = "3.1";
+  version = "3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tribler";
     repo = "py-ipv8";
     tag = version;
-    hash = "sha256-HamjKVuBPSicoP/GldO5kg2Eay50ti03wzeNaPAl0qI=";
+    hash = "sha256-lvkMWMwpKEbHcHZQ3rbG9MOS1/tufa/KphQT9iz5PcQ=";
   };
 
   build-system = [ setuptools ];
