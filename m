From: "Ruby Iris Juric" <ruby@srxl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sharkey: add tmarkus as maintainer
Date: Tue, 05 Aug 2025 11:42:24 +0000
Message-ID: <431142.patch.64a200b22ab0@nixpkgs.nixlore.dev>
In-Reply-To: <431142@nixpkgs.nixlore.dev>
References: <431142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431142/commits/64a200b22ab02d5b5af00f255f34c6523fcb3824
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/431142#pullrequestreview-3149369365
---
 nixos/modules/services/web-apps/sharkey.nix | 5 ++++-
 nixos/tests/web-apps/sharkey.nix            | 5 ++++-
 pkgs/by-name/sh/sharkey/package.nix         | 5 ++++-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/sharkey.nix b/nixos/modules/services/web-apps/sharkey.nix
index 3ff9a37784c3..9bf363279f08 100644
--- a/nixos/modules/services/web-apps/sharkey.nix
+++ b/nixos/modules/services/web-apps/sharkey.nix
@@ -296,5 +296,8 @@ in
       })
     ]);
 
-  meta.maintainers = with lib.maintainers; [ srxl ];
+  meta.maintainers = with lib.maintainers; [
+    srxl
+    tmarkus
+  ];
 }
diff --git a/nixos/tests/web-apps/sharkey.nix b/nixos/tests/web-apps/sharkey.nix
index f3261e612100..3a07493178b5 100644
--- a/nixos/tests/web-apps/sharkey.nix
+++ b/nixos/tests/web-apps/sharkey.nix
@@ -49,5 +49,8 @@ in
           machine.succeed("curl --fail http://localhost:3000")
     '';
 
-  meta.maintainers = with lib.maintainers; [ srxl ];
+  meta.maintainers = with lib.maintainers; [
+    srxl
+    tmarkus
+  ];
 }
diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index 42d1aca219ee..33b3087d9d08 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -161,6 +161,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "sharkey";
-    maintainers = with lib.maintainers; [ srxl ];
+    maintainers = with lib.maintainers; [
+      srxl
+      tmarkus
+    ];
   };
 })
