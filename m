From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 5.0.0 -> 5.0.3
Date: Fri, 27 Nov 2026 23:10:41 +0000
Message-ID: <594377.patch.46ba6cb55123@nixpkgs.nixlore.dev>
In-Reply-To: <594377@nixpkgs.nixlore.dev>
References: <594377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594377/commits/46ba6cb55123710f641e1e812e93341e98f0e683
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index ed6613ae9f1c..5b012cbfe2ea 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -12,7 +12,7 @@
   nix-update-script,
 }:
 let
-  version = "5.0.0";
+  version = "5.0.3";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-FC8VF+o5z/vEomqGAaxWJYBr/ni9Q3M3u9E+e3vBsOQ=";
+    hash = "sha256-JvWE3VZPH/7VmAWFVoEO10NjAdATlSk//CnqEkNsRc4=";
   };
 
   dontUnpack = true;
