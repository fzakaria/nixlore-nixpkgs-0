From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopensprinkler: 0.7.15 -> 0.7.17
Date: Sun, 03 May 2026 18:01:09 +0000
Message-ID: <516176.patch.54b7cc79486f@nixpkgs.nixlore.dev>
In-Reply-To: <516176@nixpkgs.nixlore.dev>
References: <516176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516176/commits/54b7cc79486f85d4a6a42e02b8090b4bbf9e8fcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopensprinkler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
index 52872cc92cff..e94d337a50d5 100644
--- a/pkgs/development/python-modules/pyopensprinkler/default.nix
+++ b/pkgs/development/python-modules/pyopensprinkler/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyopensprinkler";
-  version = "0.7.15";
+  version = "0.7.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "py-opensprinkler";
     rev = version;
-    hash = "sha256-OfC3YYP2GeoiJh+3Ti35dmjtjg4xpN7KXPy/5BA3pPs=";
+    hash = "sha256-5iGvC7S1DdowkT4MZCkI5toy1AKYiMITwy84VYwW/0U=";
   };
 
   build-system = [ setuptools ];
