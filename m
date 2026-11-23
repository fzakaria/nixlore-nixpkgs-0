From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: 0.19.0 -> 0.20.0
Date: Mon, 23 Nov 2026 20:01:16 +0000
Message-ID: <592237.patch.06d4f2067539@nixpkgs.nixlore.dev>
In-Reply-To: <592237@nixpkgs.nixlore.dev>
References: <592237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592237/commits/06d4f20675395c9de0e4ea28b3821ccfc3b66852
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index e2f5eaf5d3b3..f1057ed8693e 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rufin";
-  version = "0.19.0";
+  version = "0.20.0";
 
   __structuredAttrs = true;
 
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rufin-app";
     repo = "rufin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D48uJ9u9uVpHfYHv4TNIqRwRrdUQYJL0dJcbWURZnPo=";
+    hash = "sha256-LwfJsM71neip2/S6D9c81cvRLX3YKAKIYqOSwv7TxdE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-+TGh4/0r+BPw9LJpB/qOJekv2j7jkYjbjM9MYw9KpW4=";
+    hash = "sha256-4S69PzFxNlu6MqPidCNMf8XECDpp7AS/uWsRKry8ywk=";
   };
 
   strictDeps = true;
