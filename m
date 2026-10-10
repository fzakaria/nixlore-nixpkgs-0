From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.hepunits: 2.4.6 -> 2.4.7
Date: Sat, 10 Oct 2026 10:49:27 +0000
Message-ID: <572449.patch.ee83702a1a20@nixpkgs.nixlore.dev>
In-Reply-To: <572449@nixpkgs.nixlore.dev>
References: <572449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572449/commits/ee83702a1a2015047b3a45a5c6c71387de6c1c5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hepunits/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hepunits/default.nix b/pkgs/development/python-modules/hepunits/default.nix
index 329e32ae9ff0..5f9dc2ec5824 100644
--- a/pkgs/development/python-modules/hepunits/default.nix
+++ b/pkgs/development/python-modules/hepunits/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "hepunits";
-  version = "2.4.6";
+  version = "2.4.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vKatqTcUcWbWbp+hUlZvI3iGjXmCEcrWmQCAOZVg+jQ=";
+    hash = "sha256-376enN8mWu6hiWNSyl61BgnhXUl6A8BGa6SpIHY/Yzc=";
   };
 
   nativeBuildInputs = [
