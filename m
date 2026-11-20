From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-aw: 1.0.1 -> 1.2.2
Date: Fri, 20 Nov 2026 20:55:29 +0000
Message-ID: <590993.patch.a20fd386bae0@nixpkgs.nixlore.dev>
In-Reply-To: <590993@nixpkgs.nixlore.dev>
References: <590993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590993/commits/a20fd386bae0ff85192a0fc225127926df1e0956
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-aw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-aw/package.nix b/pkgs/by-name/gh/gh-aw/package.nix
index 0b93d758bb9b..a5a048df1217 100644
--- a/pkgs/by-name/gh/gh-aw/package.nix
+++ b/pkgs/by-name/gh/gh-aw/package.nix
@@ -6,7 +6,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gh-aw";
-  version = "1.0.1";
+  version = "1.2.2";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "github";
     repo = "gh-aw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/vDh6BRcswm5U0l72RO1nzEVsvyDd0Q5s1v0SrQTtpk=";
+    hash = "sha256-juQLEjflVZch3iq/1rBz9tf7ecTdhlLgSxMXNsirXmw=";
   };
 
-  vendorHash = "sha256-2vQSd+Esu0qEembWIiH6/3mzEdmiNwAbkZSfk5cwAUA=";
+  vendorHash = "sha256-cjz7FLnBdWN9iwF/qGS0t1LZKTZyTYfCY/ggKqpySCo=";
 
   subPackages = [ "cmd/gh-aw" ];
 
