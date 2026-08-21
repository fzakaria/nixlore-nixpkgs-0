From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.shell_cmds: update license
Date: Fri, 21 Aug 2026 16:02:31 +0000
Message-ID: <555119.patch.037be2d137b2@nixpkgs.nixlore.dev>
In-Reply-To: <555119@nixpkgs.nixlore.dev>
References: <555119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555119/commits/037be2d137b29148acf312da842cade1c17a074c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `scancode` through the source code to find those
---
 .../darwin/by-name/sh/shell_cmds/package.nix      | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix b/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
index 955a2bc84542..ca8a68878872 100644
--- a/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
@@ -63,9 +63,16 @@ mkAppleDerivation {
 
   meta = {
     description = "Darwin shell commands and the Almquist shell";
-    license = [
-      lib.licenses.bsd2
-      lib.licenses.bsd3
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        apple-psl20
+        bsd2
+        bsd2WithViews
+        bsd3
+        bsdOriginal
+        bsdOriginalUC
+        publicDomain
+      ];
   };
 }
