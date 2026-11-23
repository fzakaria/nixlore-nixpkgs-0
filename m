From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynacat: 3.0.2 -> 3.0.3
Date: Mon, 23 Nov 2026 05:37:36 +0000
Message-ID: <591976.patch.22db3ce032a4@nixpkgs.nixlore.dev>
In-Reply-To: <591976@nixpkgs.nixlore.dev>
References: <591976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591976/commits/22db3ce032a437e90c54ca37dc51193706227ff0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynacat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dy/dynacat/package.nix b/pkgs/by-name/dy/dynacat/package.nix
index 64574279b889..f2b94df5b9da 100644
--- a/pkgs/by-name/dy/dynacat/package.nix
+++ b/pkgs/by-name/dy/dynacat/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dynacat";
-  version = "3.0.2";
+  version = "3.0.3";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "Panonim";
     repo = "dynacat";
     tag = finalAttrs.version;
-    hash = "sha256-Pqo/2MYFzqoGA8SrK6vzv3ndxnnHHXiyXkYyIPRhiGk=";
+    hash = "sha256-ljJAAvwEy6qR48fatbHxDplc/bsLbuV9qsJ3Dzyys9k=";
   };
 
-  vendorHash = "sha256-RyCKxVKyt0Srcpc9fKu0lXuq9HgO4/dqSNDciRhOa2U=";
+  vendorHash = "sha256-lq1iJ0ZiKt68jFrVs6TJMewbO1kswhew8b4nh94ufjk=";
 
   ldflags = [
     "-s"
