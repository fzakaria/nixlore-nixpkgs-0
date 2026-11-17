From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjs: 140.2 -> 140.3
Date: Tue, 17 Nov 2026 01:00:49 +0000
Message-ID: <589268.patch.5eabd9bab963@nixpkgs.nixlore.dev>
In-Reply-To: <589268@nixpkgs.nixlore.dev>
References: <589268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589268/commits/5eabd9bab963463817e9ea99025e17848079d9cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cj/cjs/package.nix b/pkgs/by-name/cj/cjs/package.nix
index f23156b31f0f..6ef492a7e1b7 100644
--- a/pkgs/by-name/cj/cjs/package.nix
+++ b/pkgs/by-name/cj/cjs/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cjs";
-  version = "140.2";
+  version = "140.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cjs";
     tag = finalAttrs.version;
-    hash = "sha256-gwGS9OIHycPkbHYcfaUW/M5UMi7QepY7pqaL/Ykl8vg=";
+    hash = "sha256-kP2pAP2cTDtvxPS//UnWqIT8SNHcBiC83EiGzYH68gg=";
   };
 
   outputs = [
