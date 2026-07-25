From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-bot-api: 9.2 -> 10.1
Date: Sat, 25 Jul 2026 20:32:19 +0000
Message-ID: <545741.patch.800c6e4cdf26@nixpkgs.nixlore.dev>
In-Reply-To: <545741@nixpkgs.nixlore.dev>
References: <545741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545741/commits/800c6e4cdf262eb4f43660f47aac6638734df3a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6e7a1584a1f79451ee38850dae931f5c03fb92a)
---
 pkgs/by-name/te/telegram-bot-api/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telegram-bot-api/package.nix b/pkgs/by-name/te/telegram-bot-api/package.nix
index 2c40c961f145..6a73b8af8e54 100644
--- a/pkgs/by-name/te/telegram-bot-api/package.nix
+++ b/pkgs/by-name/te/telegram-bot-api/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation {
   pname = "telegram-bot-api";
-  version = "9.2";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "tdlib";
     repo = "telegram-bot-api";
     # https://github.com/tdlib/telegram-bot-api/issues/783
-    rev = "3b6a0b769c4a7fbe064087a4ad9fe6b1dbda498f";
-    hash = "sha256-EpDO1ulIT/RIUjc06BtGRpqdQIMpma5+DRy7i8YVhiU=";
+    rev = "0a9e5696ba149c99bedf972f040d2e28776a8a4f";
+    hash = "sha256-F3TYYB5sI8nadiHUaxW5BOC1XMnEfsrZQX2dLJXA5Mg=";
     fetchSubmodules = true;
   };
 
