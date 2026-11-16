From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyt: 0.0.7 -> 0.1.2
Date: Mon, 16 Nov 2026 18:43:29 +0000
Message-ID: <589121.patch.6abe16d7fa70@nixpkgs.nixlore.dev>
In-Reply-To: <589121@nixpkgs.nixlore.dev>
References: <589121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589121/commits/6abe16d7fa700742a73f39bfdabe4fbe1208075b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proxyt/package.nix b/pkgs/by-name/pr/proxyt/package.nix
index 37962bc86288..b6e96c25c44e 100644
--- a/pkgs/by-name/pr/proxyt/package.nix
+++ b/pkgs/by-name/pr/proxyt/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "proxyt";
-  version = "0.0.7";
+  version = "0.1.2";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "jaxxstorm";
     repo = "proxyt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6+MgmhacH0oZY9ksZdBpv/tH4su8EBtHOiBIbR3ZXxo=";
+    hash = "sha256-WxGNETvuscHzUHXM/t48dHapz7q7iVl1MO4qeflsslk=";
   };
 
-  vendorHash = "sha256-eAOU4DRnvfHdIc3cXMCAHbw7AZJWkEk/u3ae+K43CVc=";
+  vendorHash = "sha256-aB9SIedNgOHF7cNjD1iQKrZsdmuFA9SbEh9Oh1FdqtY=";
 
   ldflags = [
     "-s"
