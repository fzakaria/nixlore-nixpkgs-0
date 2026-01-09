From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monitorcontrol: 4.1.1 -> 4.2.0
Date: Fri, 09 Jan 2026 02:02:13 +0000
Message-ID: <478260.patch.08eb6a1bdfbd@nixpkgs.nixlore.dev>
In-Reply-To: <478260@nixpkgs.nixlore.dev>
References: <478260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478260/commits/08eb6a1bdfbdf05a60fc7e7e562fecdb29220b56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monitorcontrol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monitorcontrol/default.nix b/pkgs/development/python-modules/monitorcontrol/default.nix
index cd40bac4b4e7..86b0dd90e3ba 100644
--- a/pkgs/development/python-modules/monitorcontrol/default.nix
+++ b/pkgs/development/python-modules/monitorcontrol/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "monitorcontrol";
-  version = "4.1.1";
+  version = "4.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "newAM";
     repo = "monitorcontrol";
     tag = version;
-    hash = "sha256-4A7Cj2PWANZOmMSB9rH++TAf6SgyQd0OFULKa4JRu0s=";
+    hash = "sha256-KyVLNZLpzmxABQQiHGniCcND7DwZwpT4gJC+sJihoag=";
   };
 
   build-system = [ setuptools ];
