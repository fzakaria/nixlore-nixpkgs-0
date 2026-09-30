From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dfasma: fix license
Date: Wed, 30 Sep 2026 09:17:16 +0000
Message-ID: <568545.patch.fb349359c900@nixpkgs.nixlore.dev>
In-Reply-To: <568545@nixpkgs.nixlore.dev>
References: <568545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568545/commits/fb349359c900e1fbef464af5c3f7b72ea8c07976
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dfasma/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/df/dfasma/package.nix b/pkgs/by-name/df/dfasma/package.nix
index e3a3606ce09b..bca55fc585b1 100644
--- a/pkgs/by-name/df/dfasma/package.nix
+++ b/pkgs/by-name/df/dfasma/package.nix
@@ -75,10 +75,12 @@ stdenv.mkDerivation (finalAttrs: {
       amplitude, this software does not aim to be an audio editor.
     '';
     homepage = "https://gillesdegottex.gitlab.io/dfasma-website/";
-    license = [
-      lib.licenses.gpl3Plus
-      reaperFork.meta.license
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Plus
+        reaperFork.meta.license
+      ];
     platforms = lib.platforms.linux;
   };
 })
