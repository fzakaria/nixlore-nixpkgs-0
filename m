From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] commet-chat: fix use of pubspecLockFilePath
Date: Sun, 16 Aug 2026 14:07:51 +0000
Message-ID: <553331.patch.dd1a13ae6196@nixpkgs.nixlore.dev>
In-Reply-To: <553331@nixpkgs.nixlore.dev>
References: <553331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553331/commits/dd1a13ae619660afd22615e285a9b0a620b55fb9
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commet-chat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
index 9bf90ddf9f95..408a6dc9f7a9 100644
--- a/pkgs/by-name/co/commet-chat/package.nix
+++ b/pkgs/by-name/co/commet-chat/package.nix
@@ -50,7 +50,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
   strictDeps = true;
   sourceRoot = "${finalAttrs.src.name}/commet";
 
-  pubspecLockFilePath = "../pubspec.lock";
+  env.pubspecLockFilePath = "../pubspec.lock";
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
   gitHashes = {
