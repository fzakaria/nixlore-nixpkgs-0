From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oasdiff: 1.35.0 -> 1.37.0
Date: Tue, 10 Nov 2026 10:20:10 +0000
Message-ID: <586030.patch.dc2639c6fc6d@nixpkgs.nixlore.dev>
In-Reply-To: <586030@nixpkgs.nixlore.dev>
References: <586030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586030/commits/dc2639c6fc6de5c73400406a8b2d2558954903b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oasdiff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oa/oasdiff/package.nix b/pkgs/by-name/oa/oasdiff/package.nix
index 6b5e4d8851be..ab8f359814b7 100644
--- a/pkgs/by-name/oa/oasdiff/package.nix
+++ b/pkgs/by-name/oa/oasdiff/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "oasdiff";
-  version = "1.35.0";
+  version = "1.37.0";
 
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "oasdiff";
     repo = "oasdiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sd0uNzPFLKblnSivmNwRuTfHZa0uAQ9ztYaB+ze53QI=";
+    hash = "sha256-Ay9bhSOVIGfO4FTyzldVPnfhAx4jLKsOmXcQMgEm6J4=";
   };
 
-  vendorHash = "sha256-ShHiN3pmMwZTc9Ai51CwWSXOKkxuUugbR9KOYZd4JIo=";
+  vendorHash = "sha256-tJQZkSqZtLeQ0exRgMYocSh6N/iexk5Lw0uEOhnIqsM=";
 
   subPackages = [ "." ];
 
