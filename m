From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hatasmota: 0.10.1 -> 0.10.2
Date: Sat, 12 Sep 2026 10:07:45 +0000
Message-ID: <562545.patch.5c3fe57b6cfe@nixpkgs.nixlore.dev>
In-Reply-To: <562545@nixpkgs.nixlore.dev>
References: <562545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562545/commits/5c3fe57b6cfe93186d28ff43f1e4b2f43cecf378
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatasmota/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatasmota/default.nix b/pkgs/development/python-modules/hatasmota/default.nix
index fbde7ed04da5..cd0c746edbfd 100644
--- a/pkgs/development/python-modules/hatasmota/default.nix
+++ b/pkgs/development/python-modules/hatasmota/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "hatasmota";
-  version = "0.10.1";
+  version = "0.10.2";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "emontnemery";
     repo = "hatasmota";
     tag = version;
-    hash = "sha256-Be6W7+DMpMXezEQDkEN9+ei7cJXP1bGIURuXlMNyR0Y=";
+    hash = "sha256-IIOXpgBlXzeOUCvyEYAuEYzvoCKzhWSud1GbgTpa8wU=";
   };
 
   build-system = [ setuptools ];
