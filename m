From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tabbyapi: 0-unstable-2026-11-01 -> 0-unstable-2026-12-04
Date: Fri, 04 Dec 2026 18:17:30 +0000
Message-ID: <597598.patch.0ab06c6bf891@nixpkgs.nixlore.dev>
In-Reply-To: <597598@nixpkgs.nixlore.dev>
References: <597598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597598/commits/0ab06c6bf8912d0bb537750c3979adedec0c0b2b
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabbyapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index f2641121b9df..471a52cc19e9 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "tabbyapi";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-12-04";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theroyallab";
     repo = "tabbyAPI";
-    rev = "01f939c0ee10f10b5f5350047462effad01a4274";
-    hash = "sha256-Sgn7/WeLuby899gHpGNxnaTxsbYdq2yxpt3fNeLhpn8=";
+    rev = "5a9afb1620734c22aeb46af86cdd6642ea7fa970";
+    hash = "sha256-CtBVAzswuSgIfq6jqQFfziz9go8f6h9j0LkDycSr8Wg=";
   };
 
   build-system = with python3Packages; [
