From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testkube: 2.14.0 -> 2.16.0
Date: Wed, 04 Nov 2026 03:21:45 +0000
Message-ID: <582970.patch.91fa94d447ff@nixpkgs.nixlore.dev>
In-Reply-To: <582970@nixpkgs.nixlore.dev>
References: <582970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582970/commits/91fa94d447ff75212dbd0107b2e209b783d0f279
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testkube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
index a2ba1fdf2a0e..ca3b2eba2c9a 100644
--- a/pkgs/by-name/te/testkube/package.nix
+++ b/pkgs/by-name/te/testkube/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "testkube";
-  version = "2.14.0";
+  version = "2.16.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "kubeshop";
     repo = "testkube";
     tag = finalAttrs.version;
-    hash = "sha256-M4yqT9qhV4SRowEpbaOcd+iJWOwO+lrgs7Qh1Dk8+Qo=";
+    hash = "sha256-uJ++//WcSMeyz5FNeiYsJ12mm/miq54nJ1pq271hLC8=";
   };
 
-  vendorHash = "sha256-ju7qZlXjuskgK0hn/hbSGKrXCn8n5Y9VzB5o0X0JwdM=";
+  vendorHash = "sha256-/kYqo1kEMd4Q+Z5PTOOm4/IqWbCjWA00DRsHsMeYnbQ=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
