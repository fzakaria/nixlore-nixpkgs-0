From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: 3.7.16 -> 3.8.0
Date: Sat, 28 Nov 2026 10:52:41 +0000
Message-ID: <594534.patch.850813221d09@nixpkgs.nixlore.dev>
In-Reply-To: <594534@nixpkgs.nixlore.dev>
References: <594534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594534/commits/850813221d09c3655865f78bddfc5be67295aacf
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traefik/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index db3c9ba804a6..078acae0d08c 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
   fetchzip,
-  buildGo126Module,
+  buildGo127Module,
   nixosTests,
   nix-update-script,
 }:
 
-buildGo126Module (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "traefik";
-  version = "3.7.16";
+  version = "3.8.0";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${finalAttrs.version}/traefik-v${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-gEVtpTABX8SN0ffWp9k4LXRm5mftuiDgDEDsFYSKE7U=";
+    hash = "sha256-VInvElg1cea9a/3pi0bN7/KfcyYPlFHmWK1EEtxSJm0=";
     stripRoot = false;
   };
 
-  vendorHash = "sha256-3Xt2HSx2XfNSnVMi9sNmcFmTO9hZrSQv6Ilh7eRuaE0=";
+  vendorHash = "sha256-P+qkZYG81wVF09i0h3a2f8Qx90/QUulnkuV9YcQ7JJY=";
 
   proxyVendor = true;
 
