From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] captive-browser: set meta.mainProgram
Date: Sun, 23 Aug 2026 06:51:48 +0000
Message-ID: <555645.patch.a3cc2595d50b@nixpkgs.nixlore.dev>
In-Reply-To: <555645@nixpkgs.nixlore.dev>
References: <555645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555645/commits/a3cc2595d50b738903421ace3f75518fdcfcb558
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/captive-browser/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/captive-browser/package.nix b/pkgs/by-name/ca/captive-browser/package.nix
index 927a560c78ea..41244b73fb19 100644
--- a/pkgs/by-name/ca/captive-browser/package.nix
+++ b/pkgs/by-name/ca/captive-browser/package.nix
@@ -24,6 +24,7 @@ buildGoModule (finalAttrs: {
   ];
 
   meta = {
+    mainProgram = "captive-browser";
     description = "Dedicated Chrome instance to log into captive portals without messing with DNS settings";
     homepage = "https://blog.filippo.io/captive-browser";
     license = lib.licenses.mit;
