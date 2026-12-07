From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 5.0.3 -> 5.0.6
Date: Mon, 07 Dec 2026 21:51:18 +0000
Message-ID: <598966.patch.c5712fa64abc@nixpkgs.nixlore.dev>
In-Reply-To: <598966@nixpkgs.nixlore.dev>
References: <598966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598966/commits/c5712fa64abc837568c861df72d01680a29ac83b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 5b012cbfe2ea..da2183d75cc4 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -12,7 +12,7 @@
   nix-update-script,
 }:
 let
-  version = "5.0.3";
+  version = "5.0.6";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-JvWE3VZPH/7VmAWFVoEO10NjAdATlSk//CnqEkNsRc4=";
+    hash = "sha256-5HouUaN3zCzGXKS8NNzx1RRdfIsJbsiAHok2RkuGpm0=";
   };
 
   dontUnpack = true;
