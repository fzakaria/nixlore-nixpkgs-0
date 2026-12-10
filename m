From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reinkpy: 2.261020.0 -> 2.240918.1
Date: Thu, 10 Dec 2026 12:38:59 +0000
Message-ID: <600329.patch.46c794b65ee9@nixpkgs.nixlore.dev>
In-Reply-To: <600329@nixpkgs.nixlore.dev>
References: <600329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600329/commits/46c794b65ee978c76a9f8fc514e4a803b4da75bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reinkpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reinkpy/default.nix b/pkgs/development/python-modules/reinkpy/default.nix
index f3c6437dbbac..b17535d78ff8 100644
--- a/pkgs/development/python-modules/reinkpy/default.nix
+++ b/pkgs/development/python-modules/reinkpy/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "reinkpy";
-  version = "2.261020.0"; # The proper version would be 2.240918.1-unstable-2026-10-20 but then the package no longer compiles
+  version = "2.240918.1"; # The proper version would be 2.240918.1-unstable-2026-10-20 but then the package no longer compiles
   pyproject = true;
   disabled = pythonOlder "3.11";
 
