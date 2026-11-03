From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tabbyapi: 0-unstable-2026-10-11 -> 0-unstable-2026-11-01
Date: Tue, 03 Nov 2026 19:23:06 +0000
Message-ID: <582799.patch.32193ef7497c@nixpkgs.nixlore.dev>
In-Reply-To: <582799@nixpkgs.nixlore.dev>
References: <582799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582799/commits/32193ef7497c3de8b5ec8bf8eac2a801d7570b63
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabbyapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index 2bd867cd2b21..f2641121b9df 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "tabbyapi";
-  version = "0-unstable-2026-10-11";
+  version = "0-unstable-2026-11-01";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theroyallab";
     repo = "tabbyAPI";
-    rev = "2636ef602b55b5343cf3740dd55a77f21e0a8003";
-    hash = "sha256-oQnM8aYLbqwdjJOQ2l3R8iyrv5tCZrMNRjy6rwQYQTI=";
+    rev = "01f939c0ee10f10b5f5350047462effad01a4274";
+    hash = "sha256-Sgn7/WeLuby899gHpGNxnaTxsbYdq2yxpt3fNeLhpn8=";
   };
 
   build-system = with python3Packages; [
