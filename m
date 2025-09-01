From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-fuzzy: 0.4.2-unstable-2023-09-14 -> 0.5.0
Date: Mon, 01 Sep 2025 04:57:45 +0000
Message-ID: <439067.patch.289f13f29b3a@nixpkgs.nixlore.dev>
In-Reply-To: <439067@nixpkgs.nixlore.dev>
References: <439067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439067/commits/289f13f29b3a62c124aa6e91dda33ed78a01a330
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-fuzzy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scikit-fuzzy/default.nix b/pkgs/development/python-modules/scikit-fuzzy/default.nix
index d184f566657e..03e2e2f885d1 100644
--- a/pkgs/development/python-modules/scikit-fuzzy/default.nix
+++ b/pkgs/development/python-modules/scikit-fuzzy/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "scikit-fuzzy";
-  version = "0.4.2-unstable-2023-09-14";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
