From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dcmstack: 0.9-unstable-2024-12-05 -> 0.9
Date: Sat, 11 Oct 2025 16:33:24 +0000
Message-ID: <451049.patch.1518cef3644c@nixpkgs.nixlore.dev>
In-Reply-To: <451049@nixpkgs.nixlore.dev>
References: <451049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451049/commits/1518cef3644c079ef6433085bf54178d4e6d6439
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dcmstack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dcmstack/default.nix b/pkgs/development/python-modules/dcmstack/default.nix
index f4982057e9e9..68b5d88f9b23 100644
--- a/pkgs/development/python-modules/dcmstack/default.nix
+++ b/pkgs/development/python-modules/dcmstack/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "dcmstack";
-  version = "0.9-unstable-2024-12-05";
+  version = "0.9";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
