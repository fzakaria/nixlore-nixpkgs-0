From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret2: 1.0.5.1 -> 1.0.5.2
Date: Wed, 23 Sep 2026 16:48:11 +0000
Message-ID: <566260.patch.191770823420@nixpkgs.nixlore.dev>
In-Reply-To: <566260@nixpkgs.nixlore.dev>
References: <566260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566260/commits/1917708234207929acf8db0c1065de12e2ff2410
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
index 0747e703e2b2..e7e98f8631f3 100644
--- a/pkgs/by-name/za/zapret2/package.nix
+++ b/pkgs/by-name/za/zapret2/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zapret2";
-  version = "1.0.5.1";
+  version = "1.0.5.2";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bol-van";
     repo = "zapret2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JQNnuqOxkqw9VBj2182TZlrWa0iO/ZLl4lfkSBox2J4=";
+    hash = "sha256-cG/A5fC4s8m7Tvx9KiYnSgRXWZmyZ6TuoXqiPuZZrmk=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
