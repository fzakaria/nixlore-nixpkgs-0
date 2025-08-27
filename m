From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zipfile2: 0.0.12-unstable-2024-09-28 -> 0.0.12
Date: Wed, 27 Aug 2025 05:58:24 +0000
Message-ID: <437406.patch.2623ab31f1be@nixpkgs.nixlore.dev>
In-Reply-To: <437406@nixpkgs.nixlore.dev>
References: <437406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437406/commits/2623ab31f1be437e31efea246bb32be9ad3a92bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zipfile2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zipfile2/default.nix b/pkgs/development/python-modules/zipfile2/default.nix
index 68b1af2e79bd..253557bf17c0 100644
--- a/pkgs/development/python-modules/zipfile2/default.nix
+++ b/pkgs/development/python-modules/zipfile2/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "zipfile2";
-  version = "0.0.12-unstable-2024-09-28";
+  version = "0.0.12";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
