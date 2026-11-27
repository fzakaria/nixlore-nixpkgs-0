From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deltalake: 1.6.6 -> 1.7.0
Date: Fri, 27 Nov 2026 12:35:38 +0000
Message-ID: <594079.patch.484ec87a1606@nixpkgs.nixlore.dev>
In-Reply-To: <594079@nixpkgs.nixlore.dev>
References: <594079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594079/commits/484ec87a16060340413d32ec4596331e542b29f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deltalake/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
index adf1bc806fcc..7c180908bb3b 100644
--- a/pkgs/development/python-modules/deltalake/default.nix
+++ b/pkgs/development/python-modules/deltalake/default.nix
@@ -39,18 +39,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "deltalake";
-  version = "1.6.6";
+  version = "1.7.0";
   pyproject = true;
 
   # The GitHub repository does not ship a Cargo.lock
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-kYZNl620KfqLh0i09o1pras9BBf/qfEAvbhYBYkMmX8=";
+    hash = "sha256-1ZntO4NczXmlajDqx73vaiMIck7X7zRXzK/jKFEvspo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-PELrTQyjD+Rqh+kco57WahmpW/qBykd/3MVbejHsozk=";
+    hash = "sha256-BkT1nb86Sz1Ex9bubuocQ+EH/HjN2TQx4eXqZoKhmc8=";
   };
 
   # maturin >= 1.13 skips adding `-undefined dynamic_lookup` on darwin as it finds it in
