From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynacat: 3.0.3 -> 3.0.4
Date: Thu, 03 Dec 2026 03:59:53 +0000
Message-ID: <596906.patch.d0d03a991f9f@nixpkgs.nixlore.dev>
In-Reply-To: <596906@nixpkgs.nixlore.dev>
References: <596906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596906/commits/d0d03a991f9f2bb41a0a277ed4adc92dc5720eca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynacat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dy/dynacat/package.nix b/pkgs/by-name/dy/dynacat/package.nix
index f2b94df5b9da..48ec12646a9b 100644
--- a/pkgs/by-name/dy/dynacat/package.nix
+++ b/pkgs/by-name/dy/dynacat/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dynacat";
-  version = "3.0.3";
+  version = "3.0.4";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "Panonim";
     repo = "dynacat";
     tag = finalAttrs.version;
-    hash = "sha256-ljJAAvwEy6qR48fatbHxDplc/bsLbuV9qsJ3Dzyys9k=";
+    hash = "sha256-qeiD6PO88WRl1VWhDNFfQGvk5PdDhZ02bf6jaZS4V+g=";
   };
 
-  vendorHash = "sha256-lq1iJ0ZiKt68jFrVs6TJMewbO1kswhew8b4nh94ufjk=";
+  vendorHash = "sha256-/ksmji8K/qUw8XjCJjPHO+79YbHZMQEZpm82CSOmRss=";
 
   ldflags = [
     "-s"
