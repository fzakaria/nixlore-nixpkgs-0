From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lixPackageSets.stable.nurl: init at 0.4.0
Date: Mon, 09 Feb 2026 03:17:44 +0000
Message-ID: <488574.patch.c9ce72f4a2c7@nixpkgs.nixlore.dev>
In-Reply-To: <488574@nixpkgs.nixlore.dev>
References: <488574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488574/commits/c9ce72f4a2c7faac031c14a22ebf1079d60a383e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 5aaeeacb082b..c1f5c0f8260a 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -25,6 +25,7 @@
   colmena,
   nix-update,
   nix-init,
+  nurl,
 
   storeDir ? "/nix/store",
   stateDir ? "/nix/var",
@@ -144,6 +145,10 @@ let
           nix-init = nix-init.override {
             nix = self.lix;
           };
+
+          nurl = nurl.override {
+            nix = self.lix;
+          };
         };
     };
 
