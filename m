From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rmrl: 0.2.1-unstable-2023-06-01 -> 0.2.1
Date: Thu, 28 Aug 2025 19:59:09 +0000
Message-ID: <438009.patch.793a0f954c03@nixpkgs.nixlore.dev>
In-Reply-To: <438009@nixpkgs.nixlore.dev>
References: <438009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438009/commits/793a0f954c03961d0b3a9691df80b94f47727150
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rmrl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rmrl/default.nix b/pkgs/development/python-modules/rmrl/default.nix
index 25ab4201ffbf..b35fa142dd82 100644
--- a/pkgs/development/python-modules/rmrl/default.nix
+++ b/pkgs/development/python-modules/rmrl/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage {
   pname = "rmrl";
-  version = "0.2.1-unstable-2023-06-01";
+  version = "0.2.1";
 
   disabled = pythonOlder "3.10";
 
