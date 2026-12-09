From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammu: 1.45.2 -> 1.45.3
Date: Wed, 09 Dec 2026 14:29:51 +0000
Message-ID: <599859.patch.f376dfc48a96@nixpkgs.nixlore.dev>
In-Reply-To: <599859@nixpkgs.nixlore.dev>
References: <599859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599859/commits/f376dfc48a96ffb1e47c120e2c3e1c1b58ef6f35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gammu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gammu/package.nix b/pkgs/by-name/ga/gammu/package.nix
index 18f1ae13cd9c..75f97024c495 100644
--- a/pkgs/by-name/ga/gammu/package.nix
+++ b/pkgs/by-name/ga/gammu/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gammu";
-  version = "1.45.2";
+  version = "1.45.3";
 
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gammu";
     repo = "gammu";
     rev = finalAttrs.version;
-    sha256 = "sha256-qEv5kiVRZ3pyH+7aVN6DaEsQ9uY0aTD9Wh4onNRUqnQ=";
+    sha256 = "sha256-HxSuDpafpyYngJ0rvBwFUXzyTeEHpTEsx8BNZ1jhctc=";
   };
 
   patches = [
