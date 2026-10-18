From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badness: 0.26.0 -> 0.28.0
Date: Sun, 18 Oct 2026 23:07:56 +0000
Message-ID: <575780.patch.22e900d38c2d@nixpkgs.nixlore.dev>
In-Reply-To: <575780@nixpkgs.nixlore.dev>
References: <575780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575780/commits/22e900d38c2d02ee2f74962b54b060c1db2cf010
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/badness/package.nix b/pkgs/by-name/ba/badness/package.nix
index e0c8e8935e48..80b228c03339 100644
--- a/pkgs/by-name/ba/badness/package.nix
+++ b/pkgs/by-name/ba/badness/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "badness";
-  version = "0.26.0";
+  version = "0.28.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "badness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+mZLtfViQKA5o6A2E/AIq/mnXlIdWT4aVhUzghDxAJU=";
+    hash = "sha256-G7g1KKW4sonOUtyEVES7NAXPwn3qXhh1JRocJmcXcto=";
   };
 
-  cargoHash = "sha256-amu3Rj4Qkayhg2kys2lor7A6LhRif5L1a1xIiTteXdQ=";
+  cargoHash = "sha256-j+0s1PFR82nKn5PLM35NmzBnvEx6pYdtW63RzKNRikE=";
 
   nativeBuildInputs = [
     installShellFiles
