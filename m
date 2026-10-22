From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-librespot: 0.10.3 -> 0.10.5
Date: Thu, 22 Oct 2026 23:17:59 +0000
Message-ID: <577564.patch.d1ec7443c15a@nixpkgs.nixlore.dev>
In-Reply-To: <577564@nixpkgs.nixlore.dev>
References: <577564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577564/commits/d1ec7443c15a5b0cd006a81cc51b0c66f760d0aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-librespot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-librespot/package.nix b/pkgs/by-name/go/go-librespot/package.nix
index 25ce94dbd69d..9672af8ccb88 100644
--- a/pkgs/by-name/go/go-librespot/package.nix
+++ b/pkgs/by-name/go/go-librespot/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-librespot";
-  version = "0.10.3";
+  version = "0.10.5";
 
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     owner = "devgianlu";
     repo = "go-librespot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wjqi20q1YuZ///sdPGYSyBxvW6G51Ydw+9boXYyzZoc=";
+    hash = "sha256-lSObYalZqAYfik59L5PrH4CGcZilA7Tpzx4tVmTdsks=";
   };
 
   vendorHash = "sha256-fxB99qZE+U355iKJHIl7LgxqHmYgCiU1FpbyObTXVcQ=";
