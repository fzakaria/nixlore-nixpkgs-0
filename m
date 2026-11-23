From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchlog: 1.266.0 -> 1.268.0
Date: Mon, 23 Nov 2026 01:08:58 +0000
Message-ID: <591925.patch.5186effe4fd7@nixpkgs.nixlore.dev>
In-Reply-To: <591925@nixpkgs.nixlore.dev>
References: <591925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591925/commits/5186effe4fd761c787996d728dbf6347a78d7028
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchlog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/watchlog/package.nix b/pkgs/by-name/wa/watchlog/package.nix
index 31f5ff8b1e74..af5d87a5fde0 100644
--- a/pkgs/by-name/wa/watchlog/package.nix
+++ b/pkgs/by-name/wa/watchlog/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "watchlog";
-  version = "1.266.0";
+  version = "1.268.0";
 
   src = fetchFromGitLab {
     owner = "kevincox";
     repo = "watchlog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YNwb1HYJnsSGVo30FZLb7iXLq7XNUp4l0DmroJN70xs=";
+    hash = "sha256-wiE1BzosSVl+PeHclZXSM8Zl57HBOJa9j5lyJaq6yP4=";
   };
 
-  cargoHash = "sha256-zgtzbLArB2GFnaA//BNmV9UkTxMj7RzW5xEgiQTr/4A=";
+  cargoHash = "sha256-3U6d6I4Y6BXKOjC6nW4OOgCkp10+tpAeIIpYdEfgq8s=";
 
   meta = {
     description = "Easier monitoring of live logs";
