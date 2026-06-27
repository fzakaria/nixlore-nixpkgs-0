From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nethsm: 2.1.1 -> 2.1.2
Date: Sat, 27 Jun 2026 20:58:20 +0000
Message-ID: <536116.patch.7fb0bd95b210@nixpkgs.nixlore.dev>
In-Reply-To: <536116@nixpkgs.nixlore.dev>
References: <536116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536116/commits/7fb0bd95b210a7268d724e20b0d9051c4485323e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nethsm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nethsm/default.nix b/pkgs/development/python-modules/nethsm/default.nix
index fda4f56a015f..3d22cdba5a4f 100644
--- a/pkgs/development/python-modules/nethsm/default.nix
+++ b/pkgs/development/python-modules/nethsm/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "nethsm";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nethsm-sdk-py";
     tag = "v${version}";
-    hash = "sha256-1bU3C8dlErDpHQIqsEabi92VPC91/wTNvZnx2dDHcmw=";
+    hash = "sha256-3Fc2DH3nuMA6aRl1fUiQJTH7RkWqht9JmoZQJSgF5Rs=";
   };
 
   pythonRelaxDeps = true;
