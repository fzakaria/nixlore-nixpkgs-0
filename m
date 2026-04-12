From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gdown: 5.2.1 -> 6.1.0
Date: Sun, 12 Apr 2026 12:35:04 +0000
Message-ID: <509252.patch.d8df746f980b@nixpkgs.nixlore.dev>
In-Reply-To: <509252@nixpkgs.nixlore.dev>
References: <509252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509252/commits/d8df746f980bd5310367cb22a27fa12e44553ed9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index 4ff22bd1fa2b..86894bb373b5 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gdown";
-  version = "5.2.1";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-JHwq0fV521tmtUwE5qhxmV/I/XAhcIuVC4unsyz5AyM=";
+    hash = "sha256-NhxuBMbKM131C51x9AvP6atw+yahsOiQpCcmd4E4lVM=";
   };
 
   build-system = [
