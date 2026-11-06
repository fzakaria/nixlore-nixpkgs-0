From: "Anas Elgarhy" <anas.elgarhy.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lrcget: 2.2.1 -> 2.2.2
Date: Fri, 06 Nov 2026 17:19:14 +0000
Message-ID: <584094.patch.1c59a95df62a@nixpkgs.nixlore.dev>
In-Reply-To: <584094@nixpkgs.nixlore.dev>
References: <584094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584094/commits/1c59a95df62ab51b193be213d4f9913d1dcb69f4
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lrcget/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
index 6562ff8b8aa8..990cf6456fa4 100644
--- a/pkgs/by-name/lr/lrcget/package.nix
+++ b/pkgs/by-name/lr/lrcget/package.nix
@@ -23,13 +23,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lrcget";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "tranxuanthang";
     repo = "lrcget";
     tag = version;
-    hash = "sha256-PI5yKVFGm4kdefLXltEq/WupJ5HKe3tqSm0O0DJOa/Q=";
+    hash = "sha256-JYWeV0iXpoYu5yUIjLA6nNBvzTS6YDieXWE689+ZVXs=";
   };
 
   patches = [
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
 
-  cargoHash = "sha256-qrJnEqmqCC6iDMbDY3W8/E5+J3qjLdLRLza3lgi954w=";
+  cargoHash = "sha256-n+yuDE5HNXiup2X8dyM7qEJudhe4kj/e7gY7BGsNTxI=";
 
   # FIXME: This is a workaround, because we have a git dependency node_modules/lrc-kit contains install scripts
   # but has no lockfile, which is something that will probably break.
