From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bk7231tools: 2.0.2 -> 2.1.0
Date: Fri, 22 Aug 2025 20:35:03 +0000
Message-ID: <435974.patch.011a6b6d2b92@nixpkgs.nixlore.dev>
In-Reply-To: <435974@nixpkgs.nixlore.dev>
References: <435974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435974/commits/011a6b6d2b92ace11012b5a02fb2f8e50d668636
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bk7231tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bk7231tools/default.nix b/pkgs/development/python-modules/bk7231tools/default.nix
index cde2416c8126..1bbb1ef4cdcf 100644
--- a/pkgs/development/python-modules/bk7231tools/default.nix
+++ b/pkgs/development/python-modules/bk7231tools/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "bk7231tools";
-  version = "2.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tuya-cloudcutter";
     repo = "bk7231tools";
     tag = "v${version}";
-    hash = "sha256-Ag63VNBSKEPDaxhS40SVB8rKIJRS1IsrZ9wSD0FglSU=";
+    hash = "sha256-+gjcXSkPb6BI3rSZekGWgQcFtAN23tyvZLEKQvtUlFU=";
   };
 
   pythonRelaxDeps = [
