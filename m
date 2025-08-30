From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.filterpy: 1.4.5-unstable-2022-08-23 -> 1.4.5
Date: Sat, 30 Aug 2025 23:53:37 +0000
Message-ID: <438760.patch.cacae755c1f6@nixpkgs.nixlore.dev>
In-Reply-To: <438760@nixpkgs.nixlore.dev>
References: <438760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438760/commits/cacae755c1f6d225e85b61565cc8c8d3558f5ccd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filterpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/filterpy/default.nix b/pkgs/development/python-modules/filterpy/default.nix
index 9522b0c4c27e..988ec6e3d2b9 100644
--- a/pkgs/development/python-modules/filterpy/default.nix
+++ b/pkgs/development/python-modules/filterpy/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "filterpy";
-  version = "1.4.5-unstable-2022-08-23";
+  version = "1.4.5";
   pyproject = true;
 
   disabled = !isPy3k;
