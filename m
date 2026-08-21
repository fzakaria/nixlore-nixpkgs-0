From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.adv_cmds: update license
Date: Fri, 21 Aug 2026 16:03:06 +0000
Message-ID: <555120.patch.59c8f36d031d@nixpkgs.nixlore.dev>
In-Reply-To: <555120@nixpkgs.nixlore.dev>
References: <555120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555120/commits/59c8f36d031db74220174aec4c06180339224407
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went through the source code with `scancode` to find these licenses
---
 .../darwin/by-name/ad/adv_cmds/package.nix      | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
index 3c086e1f2549..3fab94b4a4c0 100644
--- a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
@@ -97,9 +97,18 @@ mkAppleDerivation {
 
   meta = {
     description = "Advanced commands package for Darwin";
-    license = [
-      lib.licenses.apple-psl10
-      lib.licenses.apple-psl20
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        apple-psl10
+        apple-psl20
+        bsd2
+        bsd2WithViews
+        bsd3
+        bsdOriginalUC
+        cddl
+        publicDomain
+        smlnj
+      ];
   };
 }
