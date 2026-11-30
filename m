From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: 0.20.0 -> 0.21.0
Date: Mon, 30 Nov 2026 18:40:53 +0000
Message-ID: <595705.patch.4a41310aab72@nixpkgs.nixlore.dev>
In-Reply-To: <595705@nixpkgs.nixlore.dev>
References: <595705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595705/commits/4a41310aab722ac467ce5e239549c362af3ad501
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index f1057ed8693e..d331b74fcbbd 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rufin";
-  version = "0.20.0";
+  version = "0.21.0";
 
   __structuredAttrs = true;
 
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rufin-app";
     repo = "rufin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LwfJsM71neip2/S6D9c81cvRLX3YKAKIYqOSwv7TxdE=";
+    hash = "sha256-p70VUwmU2QfkA3O1OLe4auE3mgAZ0PmFPxnmyg3Jmyc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-4S69PzFxNlu6MqPidCNMf8XECDpp7AS/uWsRKry8ywk=";
+    hash = "sha256-MgL/Krdf6BcOpURmBsWaKjBvp1u4ioS1t/s+YgF1THE=";
   };
 
   strictDeps = true;
