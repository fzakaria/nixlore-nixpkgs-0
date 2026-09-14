From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtpass: 1.7.0 -> 1.8.2
Date: Mon, 14 Sep 2026 02:30:17 +0000
Message-ID: <563069.patch.1bf5f1ec65cc@nixpkgs.nixlore.dev>
In-Reply-To: <563069@nixpkgs.nixlore.dev>
References: <563069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563069/commits/1bf5f1ec65cc20bdd0c9856d6684f1040f2990f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtpass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index 5b6fa8274981..477ed6e37ded 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtpass";
-  version = "1.7.0";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "IJHack";
     repo = "QtPass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0qbKM24v7xRiuBEs+rHP2l1W8bCl7uJRc3jzpDdjp/c=";
+    hash = "sha256-6Ba0PXnK52mlwV4yx60Pg7pZXuxRNQkP550ve8ED9KA=";
   };
 
   postPatch = ''
