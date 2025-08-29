From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.terminaltables3: 4.0.0-unstable-2024-07-21 -> 4.0.0
Date: Fri, 29 Aug 2025 14:12:06 +0000
Message-ID: <438279.patch.0ae57f42856a@nixpkgs.nixlore.dev>
In-Reply-To: <438279@nixpkgs.nixlore.dev>
References: <438279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438279/commits/0ae57f42856a9a172b1dcadc146a6dea91427db2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/terminaltables3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
index ea4351ea7007..da766271de02 100644
--- a/pkgs/development/python-modules/terminaltables3/default.nix
+++ b/pkgs/development/python-modules/terminaltables3/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "terminaltables3";
-  version = "4.0.0-unstable-2024-07-21";
+  version = "4.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
