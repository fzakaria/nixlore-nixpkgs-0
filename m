From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hatasmota: 0.10.0 -> 0.10.1
Date: Thu, 11 Sep 2025 04:17:40 +0000
Message-ID: <441955.patch.24576b4e3710@nixpkgs.nixlore.dev>
In-Reply-To: <441955@nixpkgs.nixlore.dev>
References: <441955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441955/commits/24576b4e371009ab90b8547e2fd05b0f8e408acf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatasmota/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatasmota/default.nix b/pkgs/development/python-modules/hatasmota/default.nix
index 640030b8eac2..af0d5c4cce88 100644
--- a/pkgs/development/python-modules/hatasmota/default.nix
+++ b/pkgs/development/python-modules/hatasmota/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "hatasmota";
-  version = "0.10.0";
+  version = "0.10.1";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "emontnemery";
     repo = "hatasmota";
     tag = version;
-    hash = "sha256-T4C0lgVKmlHHuVPzrqC3Mm089TfzY2JCZK73be1W5+w=";
+    hash = "sha256-Be6W7+DMpMXezEQDkEN9+ei7cJXP1bGIURuXlMNyR0Y=";
   };
 
   build-system = [ setuptools ];
