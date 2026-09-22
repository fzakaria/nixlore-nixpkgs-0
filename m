From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tabbyapi: 0-unstable-2026-09-14 -> 0-unstable-2026-09-28
Date: Tue, 22 Sep 2026 17:12:39 +0000
Message-ID: <565935.patch.906d7e4906d9@nixpkgs.nixlore.dev>
In-Reply-To: <565935@nixpkgs.nixlore.dev>
References: <565935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565935/commits/906d7e4906d94d4d3c4c978866c28b309f359277
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabbyapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index 58a6e39e1a23..ca112bb2b11d 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "tabbyapi";
-  version = "0-unstable-2026-09-14";
+  version = "0-unstable-2026-09-28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theroyallab";
     repo = "tabbyAPI";
-    rev = "53da7919d4e45c63f4acbcbbc00cbe0f60a1ce65";
-    hash = "sha256-oKVxMoyMWZCuwLbsimTXO05Hdsw/2u2SVeYSFm1XsFg=";
+    rev = "be74bf0a00bcb3a518e6feb7606f150c189be637";
+    hash = "sha256-VnqD6nTgMx++zSjsLr5hpMH2jdGkreugXPcjQMQF6Mg=";
   };
 
   build-system = with python3Packages; [
